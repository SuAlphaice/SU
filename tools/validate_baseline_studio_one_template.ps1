param(
    [string]$TemplateDirectory = ''
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$repoRoot = Split-Path -Parent $PSScriptRoot
$templateName = 'SU Baseline Recording and Mix'
if ([string]::IsNullOrWhiteSpace($TemplateDirectory)) {
    $TemplateDirectory = Join-Path $repoRoot ('templates\' + $templateName)
}
$dataPath = Join-Path $TemplateDirectory ($templateName + '.data')
$songPath = Join-Path $TemplateDirectory ($templateName + '.song')
$descriptorPath = Join-Path $TemplateDirectory ($templateName + '.songtemplate')
$utf8 = [System.Text.UTF8Encoding]::new($false)
$script:passCount = 0

function Assert-Condition([bool]$Condition, [string]$Message) {
    if (-not $Condition) {
        throw "QC FAILED: $Message"
    }
}

function Read-ZipEntryText($Archive, [string]$EntryName) {
    $entry = $Archive.GetEntry($EntryName)
    if ($null -eq $entry) {
        throw "QC FAILED: Archive entry is missing: $EntryName"
    }
    $stream = $entry.Open()
    $reader = [System.IO.StreamReader]::new($stream, [System.Text.Encoding]::UTF8, $true)
    try {
        return $reader.ReadToEnd()
    }
    finally {
        $reader.Dispose()
        $stream.Dispose()
    }
}

function ConvertFrom-StudioXml([string]$Text) {
    if ($Text.Length -gt 0 -and $Text[0] -eq [char]0xFEFF) {
        $Text = $Text.Substring(1)
    }
    $document = [System.Xml.XmlDocument]::new()
    $document.PreserveWhitespace = $true
    $document.LoadXml($Text.Replace('x:id', 'x_id'))
    return ,$document
}

function Pass([string]$Message) {
    $script:passCount++
    Write-Output ("PASS " + $Message)
}

Assert-Condition (Test-Path -LiteralPath $dataPath) 'Native .data archive exists'
Assert-Condition (Test-Path -LiteralPath $songPath) 'Direct-open .song archive exists'
Assert-Condition (Test-Path -LiteralPath $descriptorPath) 'Template descriptor exists'
$dataHash = (Get-FileHash -LiteralPath $dataPath -Algorithm SHA256).Hash
$songHash = (Get-FileHash -LiteralPath $songPath -Algorithm SHA256).Hash
Assert-Condition ($dataHash -eq $songHash) '.song and .data contain the same project archive'
$descriptor = ConvertFrom-StudioXml (Get-Content -Raw -LiteralPath $descriptorPath)
$descriptorData = $descriptor.SelectSingleNode('/DocumentTemplate/Attribute[@id="Document:Template"]').GetAttribute('value')
$descriptorTitle = $descriptor.SelectSingleNode('/DocumentTemplate/Attribute[@id="Document:Title"]').GetAttribute('value')
Assert-Condition ($descriptorData -eq ($templateName + '.data')) 'Template descriptor references the matching data archive'
Assert-Condition ($descriptorTitle -eq $templateName) 'Template descriptor title matches the template'
Pass 'Output files and template descriptor'

$archive = [System.IO.Compression.ZipFile]::OpenRead($dataPath)
try {
    $entryNames = @{}
    foreach ($entry in $archive.Entries) {
        $entryNames[$entry.FullName] = $true
    }
    foreach ($required in @('metainfo.xml', 'Song/song.xml', 'Devices/audiomixer.xml', 'Devices/mixerconsole.xml')) {
        Assert-Condition $entryNames.ContainsKey($required) "Required Studio One archive entry: $required"
    }

    foreach ($entry in $archive.Entries) {
        if ($entry.FullName -in @('metainfo.xml', 'Song/song.xml', 'Devices/audiomixer.xml', 'Devices/mixerconsole.xml') -or
            $entry.FullName -match '^Presets/Channels/.+\.fxpreset$') {
            $xmlText = Read-ZipEntryText $archive $entry.FullName
            try {
                [void](ConvertFrom-StudioXml $xmlText)
            }
            catch {
                throw "QC FAILED: Invalid XML in $($entry.FullName): $($_.Exception.Message)"
            }
        }
    }

    $meta = ConvertFrom-StudioXml (Read-ZipEntryText $archive 'metainfo.xml')
    $metaTitle = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Document:Title"]').GetAttribute('value')
    $generator = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Document:Generator"]').GetAttribute('value')
    $trackCount = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Media:TrackCount"]').GetAttribute('value')
    Assert-Condition ($metaTitle -eq $templateName) 'Archive title matches the template'
    Assert-Condition ($generator -match 'Studio One/4\.6\.2') 'Archive records Studio One 4.6.2 as generator'
    Assert-Condition ($trackCount -eq '5') 'Five audio tracks are preserved from the starter'
    Pass 'Archive and embedded XML are readable'

    $mixer = ConvertFrom-StudioXml (Read-ZipEntryText $archive 'Devices/audiomixer.xml')
    $channelsRoot = $mixer.SelectSingleNode('/AudioMixer/Attributes[@x_id="channels"]')
    $channelByUid = @{}
    $channelByLabel = @{}
    $uniqueIds = [System.Collections.Generic.List[string]]::new()
    foreach ($group in $channelsRoot.SelectNodes('./ChannelGroup')) {
        foreach ($channel in $group.ChildNodes) {
            if ($channel.NodeType -ne [System.Xml.XmlNodeType]::Element) {
                continue
            }
            $uidNode = $channel.SelectSingleNode('./UID[@x_id="uniqueID"]')
            if ($null -ne $uidNode) {
                $uid = $uidNode.GetAttribute('uid')
                Assert-Condition (-not $channelByUid.ContainsKey($uid)) "Unique channel identifier: $uid"
                $channelByUid[$uid] = $channel
                if ($channel.GetAttribute('label')) {
                    $channelByLabel[$channel.GetAttribute('label')] = $channel
                }
            }
            foreach ($uidNode in $channel.SelectNodes('.//UID[@x_id="uniqueID"]')) {
                $uniqueIds.Add($uidNode.GetAttribute('uid'))
            }
        }
    }
    $uniqueSet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($uid in $uniqueIds) {
        Assert-Condition ($uniqueSet.Add($uid)) "Unique device and channel identifier: $uid"
    }

    $expectedLabels = @(
        '01 RAW LEAD - RECORD DRY',
        '02 LEAD FX - COPY HERE',
        '03 DOUBLES - PACKING',
        '04 AD-LIBS - THROWS',
        '05 BEAT - IMPORT HERE',
        'BUS VOCALS',
        'BUS MUSIC',
        'MIX BUS',
        'R VOX ROOM',
        'D VOX TEMPO',
        'R MUSIC ROOM',
        'D MUSIC TEMPO'
    )
    foreach ($label in $expectedLabels) {
        Assert-Condition $channelByLabel.ContainsKey($label) "Channel label: $label"
    }
    Assert-Condition ($channelsRoot.SelectSingleNode('./ChannelGroup[@name="AudioGroup"]').SelectNodes('./AudioGroupChannel').Count -eq 3) 'Three stem/mix buses are present'
    Assert-Condition ($channelsRoot.SelectSingleNode('./ChannelGroup[@name="AudioEffect"]').SelectNodes('./AudioEffectChannel').Count -eq 4) 'Four shared effect returns are present'

    foreach ($connection in $mixer.SelectNodes('//Connection[@objectID]')) {
        $objectId = $connection.GetAttribute('objectID')
        $slash = $objectId.IndexOf('/')
        Assert-Condition ($slash -gt 0) "Connection has a channel address: $objectId"
        $targetUid = $objectId.Substring(0, $slash)
        Assert-Condition $channelByUid.ContainsKey($targetUid) "Connection destination exists: $objectId"
    }
    Pass 'Channel IDs, track layout, and connection targets'

    $routes = @{
        '01 RAW LEAD - RECORD DRY' = 'BUS VOCALS'
        '02 LEAD FX - COPY HERE' = 'BUS VOCALS'
        '03 DOUBLES - PACKING' = 'BUS VOCALS'
        '04 AD-LIBS - THROWS' = 'BUS VOCALS'
        '05 BEAT - IMPORT HERE' = 'BUS MUSIC'
        'R VOX ROOM' = 'BUS VOCALS'
        'D VOX TEMPO' = 'BUS VOCALS'
        'R MUSIC ROOM' = 'BUS MUSIC'
        'D MUSIC TEMPO' = 'BUS MUSIC'
        'BUS VOCALS' = 'MIX BUS'
        'BUS MUSIC' = 'MIX BUS'
        'MIX BUS' = 'Main'
    }
    foreach ($sourceLabel in $routes.Keys) {
        $source = $channelByLabel[$sourceLabel]
        $destination = $source.SelectSingleNode('./Connection[@x_id="destination"]')
        $targetUid = $destination.GetAttribute('objectID').Split('/')[0]
        Assert-Condition ($channelByUid[$targetUid].GetAttribute('label') -eq $routes[$sourceLabel]) "$sourceLabel routes to $($routes[$sourceLabel])"
    }

    $expectedSends = @{
        '01 RAW LEAD - RECORD DRY' = @()
        '02 LEAD FX - COPY HERE' = @('R VOX ROOM', 'D VOX TEMPO')
        '03 DOUBLES - PACKING' = @('R VOX ROOM', 'D VOX TEMPO')
        '04 AD-LIBS - THROWS' = @('R VOX ROOM', 'D VOX TEMPO')
        '05 BEAT - IMPORT HERE' = @('R MUSIC ROOM', 'D MUSIC TEMPO')
    }
    foreach ($sourceLabel in $expectedSends.Keys) {
        $source = $channelByLabel[$sourceLabel]
        $sendNodes = $source.SelectNodes('./Attributes[@x_id="Sends"]/Attributes[starts-with(@name,"Send")]')
        Assert-Condition ($sendNodes.Count -eq $expectedSends[$sourceLabel].Count) "$sourceLabel has the expected number of sends"
        $actualTargets = [System.Collections.Generic.List[string]]::new()
        foreach ($send in $sendNodes) {
            Assert-Condition ($send.GetAttribute('bypass') -eq '1') "$sourceLabel send starts bypassed"
            $sendConnection = $send.SelectSingleNode('./Connection[@x_id="destination"]')
            $targetUid = $sendConnection.GetAttribute('objectID').Split('/')[0]
            $actualTargets.Add($channelByUid[$targetUid].GetAttribute('label'))
        }
        foreach ($expectedTarget in $expectedSends[$sourceLabel]) {
            Assert-Condition ($actualTargets -contains $expectedTarget) "$sourceLabel send points to $expectedTarget"
        }
    }
    Pass 'Dry raw lead and bypassed sends'

    $leadFx = $channelByLabel['02 LEAD FX - COPY HERE']
    $leadEffects = [System.Collections.Generic.List[string]]::new()
    foreach ($slot in $leadFx.SelectNodes('./Attributes[@x_id="Inserts"]/Attributes[starts-with(@name,"FX")]')) {
        $device = $slot.SelectSingleNode('./Attributes[@x_id="deviceData"]')
        if ($null -ne $device) {
            $leadEffects.Add($device.GetAttribute('name'))
        }
    }
    Assert-Condition (($leadEffects -join '|') -eq 'Pro EQ|Compressor|DeEsser Mono') 'Lead FX chain matches confirmed starter plugins'
    foreach ($label in @('01 RAW LEAD - RECORD DRY', '03 DOUBLES - PACKING', '04 AD-LIBS - THROWS', '05 BEAT - IMPORT HERE', 'BUS VOCALS', 'BUS MUSIC', 'MIX BUS')) {
        $channel = $channelByLabel[$label]
        $slots = $channel.SelectNodes('./Attributes[@x_id="Inserts"]/Attributes[starts-with(@name,"FX")]')
        Assert-Condition ($slots.Count -eq 0) "$label has no active insert chain"
    }
    foreach ($returnName in @('R VOX ROOM', 'R MUSIC ROOM')) {
        $return = $channelByLabel[$returnName]
        $plugin = $return.SelectSingleNode('./Attributes[@x_id="Inserts"]/Attributes[starts-with(@name,"FX")]/Attributes[@x_id="deviceData"]')
        Assert-Condition ($plugin.GetAttribute('name') -eq 'Room Reverb') "$return uses Room Reverb"
    }
    foreach ($returnName in @('D VOX TEMPO', 'D MUSIC TEMPO')) {
        $return = $channelByLabel[$returnName]
        $plugin = $return.SelectSingleNode('./Attributes[@x_id="Inserts"]/Attributes[starts-with(@name,"FX")]/Attributes[@x_id="deviceData"]')
        Assert-Condition ($plugin.GetAttribute('name') -eq 'Beat Delay') "$return uses Beat Delay"
    }

    foreach ($presetPath in $mixer.SelectNodes('//String[@x_id="presetPath"]')) {
        $embeddedPath = $presetPath.GetAttribute('text')
        Assert-Condition $entryNames.ContainsKey($embeddedPath) "Embedded plugin preset exists: $embeddedPath"
    }
    foreach ($effectReturn in @('R VOX ROOM', 'R MUSIC ROOM')) {
        $uid = $channelByLabel[$effectReturn].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
        $path = $channelByLabel[$effectReturn].SelectSingleNode('.//String[@x_id="presetPath"]').GetAttribute('text')
        $preset = ConvertFrom-StudioXml (Read-ZipEntryText $archive $path)
        $mix = $preset.SelectSingleNode('/AudioEffectPreset/Attributes[@x_id="ParameterData"]').GetAttribute('mix')
        Assert-Condition ($mix -eq '1') "$effectReturn preset is configured as a wet return"
    }
    foreach ($effectReturn in @('D VOX TEMPO', 'D MUSIC TEMPO')) {
        $path = $channelByLabel[$effectReturn].SelectSingleNode('.//String[@x_id="presetPath"]').GetAttribute('text')
        $preset = ConvertFrom-StudioXml (Read-ZipEntryText $archive $path)
        $mix = $preset.SelectSingleNode('/AudioEffectPreset/Attributes[@x_id="ParameterData"]').GetAttribute('mix')
        Assert-Condition ($mix -eq '100') "$effectReturn preset is configured fully wet"
    }
    Pass 'Plugin chains, embedded presets, and effect return mix'

    $console = ConvertFrom-StudioXml (Read-ZipEntryText $archive 'Devices/mixerconsole.xml')
    $consoleSettings = $console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelSettings"]')
    foreach ($label in @('BUS VOCALS', 'BUS MUSIC', 'MIX BUS', 'R VOX ROOM', 'D VOX TEMPO', 'R MUSIC ROOM', 'D MUSIC TEMPO')) {
        $uid = $channelByLabel[$label].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
        $path = ([guid]$uid).ToString('N').ToUpperInvariant()
        Assert-Condition ($null -ne $consoleSettings.SelectSingleNode('./Section[@path="' + $path + '"]')) "Mixer console has a visible section for $label"
    }
    foreach ($bankName in @('ScreenBank', 'RemoteBank')) {
        $list = $console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelBanks"]/ChannelShowHidePreset[@x_id="' + $bankName + '"]/List[@x_id="visible"]')
        foreach ($label in @('BUS VOCALS', 'BUS MUSIC', 'MIX BUS', 'R VOX ROOM', 'D VOX TEMPO', 'R MUSIC ROOM', 'D MUSIC TEMPO')) {
            $uid = $channelByLabel[$label].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
            Assert-Condition ($null -ne $list.SelectSingleNode('./UID[@uid="' + $uid + '"]')) "$bankName includes $label"
        }
    }
    Pass 'Mixer console visibility for buses and returns'
}
finally {
    $archive.Dispose()
}

Write-Output ("QC PASS: " + $script:passCount + " check groups completed offline.")
