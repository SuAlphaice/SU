param(
    [switch]$Force
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$repoRoot = Split-Path -Parent $PSScriptRoot
$templateName = 'SU Baseline Recording and Mix'
$outputDirectory = Join-Path $repoRoot ('templates\' + $templateName)
$seedPath = Join-Path $repoRoot 'templates\SU Gunnr Vocal Starter\SU Gunnr Vocal Starter Shareable.song'
$vocalFactoryPath = 'C:\Program Files\PreSonus\Studio One 4\templates\Vocal Recording.data'
$musicFactoryPath = 'C:\Program Files\PreSonus\Studio One 4\templates\Singer Songwriter.data'

if (-not (Test-Path -LiteralPath $seedPath)) {
    throw "Starter song not found: $seedPath"
}
if (-not (Test-Path -LiteralPath $vocalFactoryPath)) {
    throw "Studio One 4.6.2 factory template not found: $vocalFactoryPath"
}
if (-not (Test-Path -LiteralPath $musicFactoryPath)) {
    throw "Studio One 4.6.2 factory template not found: $musicFactoryPath"
}

if ((Test-Path -LiteralPath $outputDirectory) -and -not $Force) {
    throw "Output already exists. Review it first, then rerun with -Force to replace generated files: $outputDirectory"
}
if (-not (Test-Path -LiteralPath $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory | Out-Null
}

$utf8 = [System.Text.UTF8Encoding]::new($false)

function Read-ArchiveMap([string]$Path) {
    $map = [System.Collections.Generic.Dictionary[string, byte[]]]::new([System.StringComparer]::Ordinal)
    $archive = [System.IO.Compression.ZipFile]::OpenRead($Path)
    try {
        foreach ($entry in $archive.Entries) {
            $entryStream = $entry.Open()
            $buffer = [System.IO.MemoryStream]::new()
            try {
                $entryStream.CopyTo($buffer)
                $map[$entry.FullName] = $buffer.ToArray()
            }
            finally {
                $buffer.Dispose()
                $entryStream.Dispose()
            }
        }
    }
    finally {
        $archive.Dispose()
    }
    return ,$map
}

function Read-ArchiveText($Map, [string]$EntryName) {
    if (-not $Map.ContainsKey($EntryName)) {
        throw "Archive entry not found: $EntryName"
    }
    $text = $utf8.GetString($Map[$EntryName])
    if ($text.Length -gt 0 -and $text[0] -eq [char]0xFEFF) {
        $text = $text.Substring(1)
    }
    return $text
}

function ConvertFrom-StudioXml([string]$Text) {
    $document = [System.Xml.XmlDocument]::new()
    $document.PreserveWhitespace = $true
    $document.LoadXml($Text.Replace('x:id', 'x_id'))
    return ,$document
}

function ConvertTo-StudioXml([System.Xml.XmlDocument]$Document) {
    $memory = [System.IO.MemoryStream]::new()
    $settings = [System.Xml.XmlWriterSettings]::new()
    $settings.Encoding = $utf8
    $settings.Indent = $false
    $settings.OmitXmlDeclaration = $false
    $writer = [System.Xml.XmlWriter]::Create($memory, $settings)
    try {
        $Document.Save($writer)
        $writer.Flush()
        return $utf8.GetString($memory.ToArray()).Replace('x_id', 'x:id')
    }
    finally {
        $writer.Dispose()
        $memory.Dispose()
    }
}

function Set-ArchiveXml($Map, [string]$EntryName, [System.Xml.XmlDocument]$Document) {
    $Map[$EntryName] = $utf8.GetBytes((ConvertTo-StudioXml $Document))
}

function Get-ChannelGroup([System.Xml.XmlDocument]$Document, [string]$GroupName, [switch]$Create) {
    $channels = $Document.SelectSingleNode('/AudioMixer/Attributes[@x_id="channels"]')
    foreach ($group in $channels.SelectNodes('./ChannelGroup')) {
        if ($group.GetAttribute('name') -eq $GroupName) {
            return $group
        }
    }
    if (-not $Create) {
        throw "Mixer channel group not found: $GroupName"
    }
    $group = $Document.CreateElement('ChannelGroup')
    $group.SetAttribute('name', $GroupName)
    $group.SetAttribute('flags', '1')
    [void]$channels.AppendChild($group)
    return $group
}

function Get-ChannelByLabel([System.Xml.XmlDocument]$Document, [string]$GroupName, [string]$NodeType, [string]$Label) {
    $group = Get-ChannelGroup $Document $GroupName
    foreach ($channel in $group.ChildNodes) {
        if ($channel.NodeType -eq [System.Xml.XmlNodeType]::Element -and
            $channel.LocalName -eq $NodeType -and
            $channel.GetAttribute('label') -eq $Label) {
            return $channel
        }
    }
    throw "Channel not found: $GroupName / $Label"
}

function New-ChannelClone(
    [System.Xml.XmlDocument]$TargetDocument,
    [System.Xml.XmlElement]$SourceChannel,
    [string]$NewLabel,
    [string]$NewColor,
    [int]$Ordinal
) {
    $clone = $TargetDocument.ImportNode($SourceChannel, $true)
    $clone.SetAttribute('label', $NewLabel)
    $clone.SetAttribute('name', ('Channel{0:D2}' -f $Ordinal))
    $clone.SetAttribute('color', $NewColor)
    foreach ($uidNode in $clone.SelectNodes('.//UID[@x_id="uniqueID"]')) {
        $uidNode.SetAttribute('uid', ([guid]::NewGuid().ToString('B').ToUpperInvariant()))
    }
    return $clone
}

function Set-ChannelDestination([System.Xml.XmlElement]$Channel, [string]$TargetUid, [string]$FriendlyName) {
    $connection = $Channel.SelectSingleNode('./Connection[@x_id="destination"]')
    if ($null -eq $connection) {
        $connection = $Channel.OwnerDocument.CreateElement('Connection')
        $connection.SetAttribute('x_id', 'destination')
        [void]$Channel.InsertBefore($connection, $Channel.SelectSingleNode('./Attributes[@x_id="Automation"]'))
    }
    $connection.SetAttribute('objectID', ($TargetUid + '/Input'))
    $connection.SetAttribute('friendlyName', $FriendlyName)
}

function Replace-Container([System.Xml.XmlElement]$Channel, [string]$ContainerName, [System.Xml.XmlElement]$SourceContainer) {
    $old = $Channel.SelectSingleNode('./Attributes[@x_id="' + $ContainerName + '"]')
    if ($null -eq $old) {
        throw "Channel container not found: $ContainerName on $($Channel.GetAttribute('label'))"
    }
    $replacement = $Channel.OwnerDocument.ImportNode($SourceContainer, $true)
    foreach ($uidNode in $replacement.SelectNodes('.//UID[@x_id="uniqueID"]')) {
        $uidNode.SetAttribute('uid', ([guid]::NewGuid().ToString('B').ToUpperInvariant()))
    }
    [void]$Channel.ReplaceChild($replacement, $old)
}

function Clear-Sends([System.Xml.XmlElement]$Channel) {
    $sends = $Channel.SelectSingleNode('./Attributes[@x_id="Sends"]')
    if ($null -eq $sends) {
        return
    }
    foreach ($child in @($sends.ChildNodes)) {
        if ($child.NodeType -ne [System.Xml.XmlNodeType]::Element -or $child.GetAttribute('x_id') -ne 'Presets') {
            [void]$sends.RemoveChild($child)
        }
    }
}

function Add-DisabledSend(
    [System.Xml.XmlElement]$Channel,
    [int]$Number,
    [string]$TargetUid,
    [string]$FriendlyName
) {
    $sends = $Channel.SelectSingleNode('./Attributes[@x_id="Sends"]')
    if ($null -eq $sends) {
        $sends = $Channel.OwnerDocument.CreateElement('Attributes')
        $sends.SetAttribute('x_id', 'Sends')
        [void]$Channel.AppendChild($sends)
    }
    $send = $Channel.OwnerDocument.CreateElement('Attributes')
    $send.SetAttribute('name', ('Send{0:D2}' -f $Number))
    $send.SetAttribute('bypass', '1')
    $send.SetAttribute('prefader', '0')
    $send.SetAttribute('level', '0.5')
    $send.SetAttribute('pan', '0.5')
    $connection = $Channel.OwnerDocument.CreateElement('Connection')
    $connection.SetAttribute('x_id', 'destination')
    $connection.SetAttribute('objectID', ($TargetUid + '/Input'))
    $connection.SetAttribute('friendlyName', $FriendlyName)
    [void]$send.AppendChild($connection)
    $presets = $sends.SelectSingleNode('./Attributes[@x_id="Presets"]')
    if ($null -ne $presets) {
        [void]$sends.InsertBefore($send, $presets)
    }
    else {
        [void]$sends.AppendChild($send)
    }
}

function Add-MixerConsoleChannel([System.Xml.XmlDocument]$Console, [string]$ChannelUid, [int]$Order) {
    $settings = $Console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelSettings"]')
    $section = $Console.CreateElement('Section')
    $section.SetAttribute('path', ([guid]$ChannelUid).ToString('N').ToUpperInvariant())
    $attributes = $Console.CreateElement('Attributes')
    $attributes.SetAttribute('visible', '1')
    $attributes.SetAttribute('expanded', '0')
    $attributes.SetAttribute('order', [string]$Order)
    [void]$section.AppendChild($attributes)
    [void]$settings.AppendChild($section)

    $banks = $Console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelBanks"]')
    foreach ($bankName in @('ScreenBank', 'RemoteBank')) {
        $bank = $banks.SelectSingleNode('./ChannelShowHidePreset[@x_id="' + $bankName + '"]')
        if ($null -eq $bank) {
            continue
        }
        $visible = $bank.SelectSingleNode('./List[@x_id="visible"]')
        if ($null -eq $visible) {
            $visible = $Console.CreateElement('List')
            $visible.SetAttribute('x_id', 'visible')
            [void]$bank.AppendChild($visible)
        }
        $uid = $Console.CreateElement('UID')
        $uid.SetAttribute('uid', $ChannelUid)
        [void]$visible.AppendChild($uid)
    }
}

function Save-ArchiveMap($Map, [string]$Path) {
    $fileStream = [System.IO.File]::Open($Path, [System.IO.FileMode]::Create, [System.IO.FileAccess]::ReadWrite, [System.IO.FileShare]::None)
    $archive = [System.IO.Compression.ZipArchive]::new($fileStream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
    try {
        foreach ($entryName in $Map.Keys) {
            $entry = $archive.CreateEntry($entryName, [System.IO.Compression.CompressionLevel]::Optimal)
            $stream = $entry.Open()
            try {
                $bytes = $Map[$entryName]
                $stream.Write($bytes, 0, $bytes.Length)
            }
            finally {
                $stream.Dispose()
            }
        }
    }
    finally {
        $archive.Dispose()
        $fileStream.Dispose()
    }
}

function Set-MetadataTitle($Map, [string]$NewTitle) {
    $meta = ConvertFrom-StudioXml (Read-ArchiveText $Map 'metainfo.xml')
    $title = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Document:Title"]')
    if ($null -eq $title) {
        throw 'Document title field is missing from metainfo.xml'
    }
    $title.SetAttribute('value', $NewTitle)
    $artist = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Media:Artist"]')
    if ($null -ne $artist) {
        $artist.SetAttribute('value', 'SU')
    }
    $creator = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Document:Creator"]')
    if ($null -ne $creator) {
        $creator.SetAttribute('value', 'SU')
    }
    Set-ArchiveXml $Map 'metainfo.xml' $meta
}

function Set-DelayPresetFullyWet($Map, [string]$SourceArchive, [string]$SourceEntry, [string]$DestinationEntry) {
    $sourceMap = Read-ArchiveMap $SourceArchive
    $preset = ConvertFrom-StudioXml (Read-ArchiveText $sourceMap $SourceEntry)
    $parameters = $preset.SelectSingleNode('/AudioEffectPreset/Attributes[@x_id="ParameterData"]')
    if ($null -eq $parameters) {
        throw "Beat Delay preset has no ParameterData: $SourceEntry"
    }
    $parameters.SetAttribute('mix', '100')
    $Map[$DestinationEntry] = $utf8.GetBytes((ConvertTo-StudioXml $preset))
}

function Add-MixerConsoleChannelRecords(
    [System.Xml.XmlDocument]$Console,
    [System.Collections.Generic.List[System.Xml.XmlElement]]$NewChannels
) {
    $settings = $Console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelSettings"]')
    $order = -1
    foreach ($section in $settings.SelectNodes('./Section')) {
        $value = 0
        if ([int]::TryParse($section.SelectSingleNode('./Attributes').GetAttribute('order'), [ref]$value) -and $value -gt $order) {
            $order = $value
        }
    }
    foreach ($channel in $NewChannels) {
        $order++
        $uid = $channel.SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
        Add-MixerConsoleChannel $Console $uid $order
    }
}

$seed = Read-ArchiveMap $seedPath
$vocalFactory = Read-ArchiveMap $vocalFactoryPath
$musicFactory = Read-ArchiveMap $musicFactoryPath
$mixer = ConvertFrom-StudioXml (Read-ArchiveText $seed 'Devices/audiomixer.xml')
$rawLead = Get-ChannelByLabel $mixer 'AudioTrack' 'AudioTrackChannel' '01 RAW LEAD - RECORD DRY'
$emptyInsertSource = $rawLead.SelectSingleNode('./Attributes[@x_id="Inserts"]')
$emptySendSource = $rawLead.SelectSingleNode('./Attributes[@x_id="Sends"]')

$vocalFactoryMixer = ConvertFrom-StudioXml (Read-ArchiveText $vocalFactory 'Devices/audiomixer.xml')
$musicFactoryMixer = ConvertFrom-StudioXml (Read-ArchiveText $musicFactory 'Devices/audiomixer.xml')
$vocalBusSource = Get-ChannelByLabel $vocalFactoryMixer 'AudioGroup' 'AudioGroupChannel' 'All Vocal Bus'
$roomSource = Get-ChannelByLabel $vocalFactoryMixer 'AudioEffect' 'AudioEffectChannel' 'Room Reverb'
$delaySource = Get-ChannelByLabel $musicFactoryMixer 'AudioEffect' 'AudioEffectChannel' 'Delay'

$audioOutput = Get-ChannelByLabel $mixer 'AudioOutput' 'AudioOutputChannel' 'Main'
$mainUid = $audioOutput.SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
$audioEffectGroup = Get-ChannelGroup $mixer 'AudioEffect' -Create
$audioGroupGroup = Get-ChannelGroup $mixer 'AudioGroup' -Create
$audioGroupStart = $audioGroupGroup.SelectNodes('./AudioGroupChannel').Count
$audioEffectStart = $audioEffectGroup.SelectNodes('./AudioEffectChannel').Count

$newChannels = [System.Collections.Generic.List[System.Xml.XmlElement]]::new()
$buses = @{}
$busSpecs = @(
    @{ Label = 'BUS VOCALS'; Color = 'FFFF981F'; Destination = 'MIX BUS' },
    @{ Label = 'BUS MUSIC'; Color = 'FF21A179'; Destination = 'MIX BUS' },
    @{ Label = 'MIX BUS'; Color = 'FF7777B7'; Destination = 'Main' }
)
foreach ($spec in $busSpecs) {
    $clone = New-ChannelClone $mixer $vocalBusSource $spec.Label $spec.Color ($audioGroupStart + $buses.Count + 1)
    Replace-Container $clone 'Inserts' $emptyInsertSource
    Replace-Container $clone 'Sends' $emptySendSource
    [void]$audioGroupGroup.AppendChild($clone)
    $buses[$spec.Label] = $clone
    $newChannels.Add($clone)
}
foreach ($spec in $busSpecs) {
    $destinationUid = if ($spec.Destination -eq 'Main') { $mainUid } else { $buses[$spec.Destination].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid') }
    Set-ChannelDestination $buses[$spec.Label] $destinationUid $spec.Destination
}

$fxSpecs = @(
    @{ Label = 'R VOX ROOM'; Color = 'FF6E92D8'; Source = $roomSource; Bus = 'MIX BUS'; Type = 'Room' },
    @{ Label = 'D VOX TEMPO'; Color = 'FFB086D5'; Source = $delaySource; Bus = 'MIX BUS'; Type = 'Delay' },
    @{ Label = 'R MUSIC ROOM'; Color = 'FF55A7C7'; Source = $roomSource; Bus = 'BUS MUSIC'; Type = 'Room' },
    @{ Label = 'D MUSIC TEMPO'; Color = 'FFB08B5A'; Source = $delaySource; Bus = 'BUS MUSIC'; Type = 'Delay' }
)
$fxChannels = @{}
$presetPaths = @{}
foreach ($spec in $fxSpecs) {
    $ordinal = $audioEffectStart + $fxChannels.Count + 1
    $clone = New-ChannelClone $mixer $spec.Source $spec.Label $spec.Color $ordinal
    $targetUid = $buses[$spec.Bus].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
    Set-ChannelDestination $clone $targetUid $spec.Bus
    $effectPresetPath = $clone.SelectSingleNode('.//String[@x_id="presetPath"]')
    if ($null -eq $effectPresetPath) {
        throw "Return effect is missing its embedded preset path: $($spec.Label)"
    }
    if ($spec.Type -eq 'Room') {
        $presetEntry = 'Presets/Channels/' + $spec.Label + '/1 - Room Reverb.fxpreset'
        $sourceMap = $vocalFactory
        $sourceEntry = 'Presets/Channels/Room Reverb/1 - Room Reverb.fxpreset'
        $effectPresetPath.SetAttribute('text', $presetEntry)
        $presetPaths[$spec.Label] = @{ Destination = $presetEntry; SourceMap = $sourceMap; SourceEntry = $sourceEntry }
    }
    else {
        $presetEntry = 'Presets/Channels/' + $spec.Label + '/1 - Beat Delay.fxpreset'
        $sourceMap = $musicFactory
        $sourceEntry = 'Presets/Channels/Delay/1 - Beat Delay.fxpreset'
        $effectPresetPath.SetAttribute('text', $presetEntry)
        $presetPaths[$spec.Label] = @{ Destination = $presetEntry; SourceMap = $sourceMap; SourceEntry = $sourceEntry }
    }
    [void]$audioEffectGroup.AppendChild($clone)
    $fxChannels[$spec.Label] = $clone
    $newChannels.Add($clone)
}

$trackSpecs = @(
    @{ Label = '01 RAW LEAD - RECORD DRY'; Bus = 'BUS VOCALS'; Sends = @() },
    @{ Label = '02 LEAD FX - COPY HERE'; Bus = 'BUS VOCALS'; Sends = @('R VOX ROOM', 'D VOX TEMPO') },
    @{ Label = '03 DOUBLES - PACKING'; Bus = 'BUS VOCALS'; Sends = @('R VOX ROOM', 'D VOX TEMPO') },
    @{ Label = '04 AD-LIBS - THROWS'; Bus = 'BUS VOCALS'; Sends = @('R VOX ROOM', 'D VOX TEMPO') },
    @{ Label = '05 BEAT - IMPORT HERE'; Bus = 'BUS MUSIC'; Sends = @('R MUSIC ROOM', 'D MUSIC TEMPO') }
)
foreach ($spec in $trackSpecs) {
    $track = Get-ChannelByLabel $mixer 'AudioTrack' 'AudioTrackChannel' $spec.Label
    $busUid = $buses[$spec.Bus].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
    Set-ChannelDestination $track $busUid $spec.Bus
    Clear-Sends $track
    if ($spec.Label -eq '04 AD-LIBS - THROWS') {
        Replace-Container $track 'Inserts' $emptyInsertSource
    }
    $sendNumber = 0
    foreach ($returnName in $spec.Sends) {
        $sendNumber++
        $returnUid = $fxChannels[$returnName].SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
        Add-DisabledSend $track $sendNumber $returnUid $returnName
    }
}

foreach ($spec in $fxSpecs) {
    $preset = $presetPaths[$spec.Label]
    if ($spec.Type -eq 'Room') {
        $seed[$preset.Destination] = $preset.SourceMap[$preset.SourceEntry]
    }
    else {
        Set-DelayPresetFullyWet $seed $musicFactoryPath $preset.SourceEntry $preset.Destination
    }
}

$console = ConvertFrom-StudioXml (Read-ArchiveText $seed 'Devices/mixerconsole.xml')
Add-MixerConsoleChannelRecords $console $newChannels
Set-ArchiveXml $seed 'Devices/audiomixer.xml' $mixer
Set-ArchiveXml $seed 'Devices/mixerconsole.xml' $console
Set-MetadataTitle $seed $templateName

$dataPath = Join-Path $outputDirectory ($templateName + '.data')
$songPath = Join-Path $outputDirectory ($templateName + '.song')
$descriptorPath = Join-Path $outputDirectory ($templateName + '.songtemplate')
$temporaryDataPath = Join-Path $outputDirectory ($templateName + '.data.partial')

Save-ArchiveMap $seed $temporaryDataPath
$check = [System.IO.Compression.ZipFile]::OpenRead($temporaryDataPath)
try {
    if ($check.GetEntry('Devices/audiomixer.xml') -eq $null -or $check.GetEntry('Song/song.xml') -eq $null) {
        throw 'Generated template archive is missing a required Studio One project entry'
    }
}
finally {
    $check.Dispose()
}
Move-Item -LiteralPath $temporaryDataPath -Destination $dataPath -Force
Copy-Item -LiteralPath $dataPath -Destination $songPath -Force

$descriptor = @'
<?xml version="1.0" encoding="UTF-8"?>
<DocumentTemplate>
  <Attribute id="Document:Title" value="SU Baseline Recording and Mix"/>
  <Attribute id="Document:Description" value="Dry recording paths, vocal and music buses, and shared effects returns. Studio One Professional 4.6.2."/>
  <Attribute id="Document:Template" value="SU Baseline Recording and Mix.data"/>
</DocumentTemplate>
'@
[System.IO.File]::WriteAllText($descriptorPath, $descriptor, $utf8)

$readme = @'
# SU Baseline Recording and Mix

This is the general starting blueprint that combines the repeated session, recording, gain, balance, and effects ideas in the saved theory notes. It is a practical default for Studio One Professional 4.6.2, not a universal mix recipe and not a claim about one engineer's exact settings.

![Template structure preview](structure-preview.png)

## Files

- [Studio One template descriptor](SU%20Baseline%20Recording%20and%20Mix.songtemplate) for the New Song template browser
- [Template data archive](SU%20Baseline%20Recording%20and%20Mix.data), the format referenced by the descriptor
- [Song archive](SU%20Baseline%20Recording%20and%20Mix.song), for opening as a normal song project
- [Rebuild script](../../tools/build_baseline_studio_one_template.ps1) and [offline QC script](../../tools/validate_baseline_studio_one_template.ps1)
- [Complete theory index](../../theory/README.md)

The session is 44.1 kHz, 24-bit, 4/4, and 91 BPM as a placeholder. Set the actual tempo and key for the song. No source audio or takes are included. Confirm the microphone input and audio interface before recording.

## Plugin requirements

The template uses Studio One native effects already confirmed in the local starter or Studio One 4 factory templates: Pro EQ, Compressor, DeEsser Mono, Room Reverb, and Beat Delay. See the [Studio One plugin inventory](../../plugins/studio-one-inventory.md). The lead chain is an uncalibrated starting path; tune and adjust it by listening. The four return effects are shared sends, and all sends start bypassed.

## Tracks and routing

| Channel | Purpose | Routes to | Inserts and sends |
| --- | --- | --- | --- |
| 01 RAW LEAD - RECORD DRY | Capture the clean lead and preserve the source | BUS VOCALS | No inserts or sends |
| 02 LEAD FX - COPY HERE | Copy the lead here for tuning and processing | BUS VOCALS | Pro EQ → Compressor → DeEsser Mono; room and tempo-delay sends off |
| 03 DOUBLES - PACKING | Record or copy doubles separately | BUS VOCALS | Room and tempo-delay sends off |
| 04 AD-LIBS - THROWS | Keep ad-libs and throws separate | BUS VOCALS | Room and tempo-delay sends off |
| 05 BEAT - IMPORT HERE | Import the stereo instrumental | BUS MUSIC | Music room and tempo-delay sends off |
| R VOX ROOM | Shared room space for vocal layers | MIX BUS | Room Reverb, wet return |
| D VOX TEMPO | Shared tempo-synced delay for vocal layers | MIX BUS | Beat Delay, wet return |
| R MUSIC ROOM | Shared room space for music elements | BUS MUSIC | Room Reverb, wet return |
| D MUSIC TEMPO | Shared tempo-synced delay for music elements | BUS MUSIC | Beat Delay, wet return |
| BUS VOCALS | Controls dry vocal layers as one stem | MIX BUS | Empty |
| BUS MUSIC | Controls beat and its effect returns as one stem | MIX BUS | Empty |
| MIX BUS | Sum of the vocal and music stems | Main | Empty |

Signal flow:

Raw lead, Lead FX, Doubles, and Ad-libs -> BUS VOCALS -> MIX BUS -> Main.
Vocal room and delay returns -> MIX BUS, bypassing BUS VOCALS.
Beat -> BUS MUSIC -> MIX BUS -> Main.
Music room and delay returns -> BUS MUSIC.

FX sends are created but bypassed. Enable a send only when it helps the part, then set its level while listening in context. Vocal FX returns go directly to MIX BUS, so BUS VOCALS controls the dry vocal stem while the effect returns are balanced independently. Music returns stay on BUS MUSIC. The returns are wet so the send amount controls the effect balance. Keep the raw recording track dry. If monitoring through a processed path, monitor only one vocal path at a time to avoid hearing a doubled live signal.

## Use procedure

1. Save a copy for the song. Set its tempo and key, confirm audio-device inputs, and import the beat.
2. Organize tracks by role and check the input before recording. Record the lead clean on track 01.
3. Keep the clean take unchanged. Copy it to track 02 for tuning and processing; use doubles and ad-libs on their separate tracks.
4. Start with fader balance and panning. Set the important element hierarchy before adding corrective processing.
5. Use EQ, filters, compression, gates, and saturation only to solve a heard problem or achieve a stated goal. Match output level when comparing processing.
6. Turn on shared sends selectively. Keep repeats and reverberation from masking words or the beat. Duck an effect only if it is covering the source and automation or send changes do not solve it.
7. Keep the mix bus empty while recording and balancing. Do not treat a limiter or loudness chain as a required recording step.
8. Put a reference on a temporary track routed straight to Main, outside MIX BUS. Level-match it for comparison, then mute or remove it before export. Check at a quiet monitor level and in mono/translation; recheck the mix after each meaningful change.

## Quality-control checklist

- Confirm the intended input and record-monitor path before recording.
- Keep the raw lead separate and dry; only the copied lead has the starter insert chain.
- Confirm that vocal source tracks route through BUS VOCALS, vocal effect returns route directly to MIX BUS, and music sources and returns route through BUS MUSIC.
- Turn on only the sends that serve the arrangement; check vocal intelligibility, delay repeats, low-end buildup, harshness, and peaks.
- Compare processing at matched levels, then recheck fader balance, reference level, quiet playback, and mono/translation.
- Save a new version before making a genre or artist-specific variant.

## Source crosswalk

These notes retain the transcript-derived source material, including timestamps where available:

- Track organization, signal flow, placeholder tracks and returns: [Lesson 9](../../theory/fundamentals-of-mixing-lesson-9-session-organization.md), [Lesson 10](../../theory/fundamentals-of-mixing-lesson-10-mix-signal-flow-and-three-tier-mix-structure.md), and [Building a Mix Template Parts 1](../../theory/building-mix-template-from-scratch-part-1-tracks-buses-routing.md), [2](../../theory/building-mix-template-from-scratch-part-2-plugins-mix-group-buses-parallels-placeholders.md), and [3](../../theory/building-mix-template-from-scratch-part-3-placeholder-tracks-effects-returns.md).
- Gain, signal flow, mapping, hierarchy, references, levels and panning: [Lesson 11](../../theory/fundamentals-of-mixing-lesson-11-gain-structure-of-a-mix.md), [Lesson 12](../../theory/fundamentals-of-mixing-lesson-12-mix-mapping.md), [Lesson 13](../../theory/fundamentals-of-mixing-lesson-13-mapping-your-mix-creating-a-vision-and-approach.md), [Lesson 14](../../theory/fundamentals-of-mixing-lesson-14-using-reference-mixes.md), and [Lesson 15, Part 1](../../theory/fundamentals-of-mixing-lesson-15-levels-and-panning-part-1.md) and [Part 2](../../theory/fundamentals-of-mixing-lesson-15-levels-and-panning-part-2.md).
- EQ and compression decisions: [Lesson 16, Part 1](../../theory/fundamentals-of-mixing-lesson-16-high-pass-filters-low-pass-filters-subtractive-eq.md) and [Part 2](../../theory/fundamentals-of-mixing-lesson-16-high-pass-filters-low-pass-filters-subtractive-eq-part-2.md), [Lesson 17, Part 1](../../theory/fundamentals-of-mixing-lesson-17-functional-compression-part-1.md) and [Part 2](../../theory/fundamentals-of-mixing-lesson-17-functional-compression-part-2.md), [five frequency bands](../../theory/mixing-with-mike-mixing-in-the-five-frequency-bands.md), and [compressor attack and release](../../theory/mixing-with-mike-defining-compressor-attack-release-times.md).
- Effects, reverb categories, early reflections, and effect ducking: [reverb setup](../../theory/mixing-tip-how-to-set-up-a-reverb-sound.md), [reverb categories](../../theory/reverb-categories-when-to-use-halls-rooms-plates-chambers-springs-nonlinear.md), [early reflections](../../theory/mixing-tip-creating-depth-with-early-reflections.md), and [sidechain compression on delays and reverbs](../../theory/devon-terrell-sidechain-compression-delays-reverbs.md).
- Recording separation and vocal monitoring: [Gunnr transcript research](../../theory/gunnr-how-to-sound-transcript-research.md) and [Studio One vocal playbook](../../theory/gunnr-studio-one-vocal-skill.md).
- The full list of saved notes is in the [theory index](../../theory/README.md).

## Validation limits

Generated headlessly by adapting the existing Studio One 4.6.2 starter and the installed Studio One 4 factory channel structures. The archive, XML, track names, plugin references, sends, and routing were checked offline. Studio One was not opened, and no recording or mix was auditioned; host loading and sound quality therefore remain unconfirmed.
'@
[System.IO.File]::WriteAllText((Join-Path $outputDirectory 'README.md'), $readme, $utf8)

$rootReadmePath = Join-Path $repoRoot 'templates\README.md'
$rootReadme = Get-Content -Raw -LiteralPath $rootReadmePath
$linkLine = 'The general recording and mix baseline is [SU Baseline Recording and Mix](SU%20Baseline%20Recording%20and%20Mix/README.md).'
if ($rootReadme -notmatch [regex]::Escape($linkLine)) {
    $rootReadme = $rootReadme.TrimEnd() + [Environment]::NewLine + [Environment]::NewLine + $linkLine + [Environment]::NewLine
    [System.IO.File]::WriteAllText($rootReadmePath, $rootReadme, $utf8)
}

Write-Output "Created: $dataPath"
Write-Output "Created: $songPath"
Write-Output "Created: $descriptorPath"
Write-Output "Created: $(Join-Path $outputDirectory 'README.md')"
& (Join-Path $PSScriptRoot 'validate_baseline_studio_one_template.ps1') -TemplateDirectory $outputDirectory
