param(
    [string]$SourceDirectory = (Join-Path $env:USERPROFILE 'Documents\Studio One\templates\v4'),
    [string]$OutputDirectory = ''
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$repoRoot = Split-Path -Parent $PSScriptRoot
$baselineData = Join-Path $repoRoot 'templates\SU Baseline Recording and Mix\SU Baseline Recording and Mix.data'
if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $OutputDirectory = Join-Path $repoRoot 'templates\SU Library Mix Bus Copies'
}
if (-not (Test-Path -LiteralPath $SourceDirectory)) {
    throw "Studio One template directory not found: $SourceDirectory"
}
if (-not (Test-Path -LiteralPath $baselineData)) {
    throw "Baseline MIX BUS channel source not found: $baselineData"
}
if (Test-Path -LiteralPath $OutputDirectory) {
    throw "Output already exists. Review it before choosing another destination: $OutputDirectory"
}

$utf8 = [System.Text.UTF8Encoding]::new($false)

function Read-ArchiveMap([string]$Path) {
    $map = [System.Collections.Generic.Dictionary[string, byte[]]]::new([System.StringComparer]::Ordinal)
    $archive = [System.IO.Compression.ZipFile]::OpenRead($Path)
    try {
        foreach ($entry in $archive.Entries) {
            $stream = $entry.Open()
            $buffer = [System.IO.MemoryStream]::new()
            try {
                $stream.CopyTo($buffer)
                $map[$entry.FullName] = $buffer.ToArray()
            }
            finally {
                $buffer.Dispose()
                $stream.Dispose()
            }
        }
    }
    finally { $archive.Dispose() }
    return ,$map
}

function Read-ArchiveText($Map, [string]$EntryName) {
    if (-not $Map.ContainsKey($EntryName)) { throw "Archive entry missing: $EntryName" }
    $text = $utf8.GetString($Map[$EntryName])
    if ($text.Length -gt 0 -and $text[0] -eq [char]0xFEFF) { $text = $text.Substring(1) }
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
            finally { $stream.Dispose() }
        }
    }
    finally {
        $archive.Dispose()
        $fileStream.Dispose()
    }
}

function Get-ChannelGroup([System.Xml.XmlDocument]$Document, [string]$Name, [switch]$Create) {
    $channels = $Document.SelectSingleNode('/AudioMixer/Attributes[@x_id="channels"]')
    foreach ($group in $channels.SelectNodes('./ChannelGroup')) {
        if ($group.GetAttribute('name') -eq $Name) { return $group }
    }
    if (-not $Create) { return $null }
    $group = $Document.CreateElement('ChannelGroup')
    $group.SetAttribute('name', $Name)
    $group.SetAttribute('flags', '1')
    [void]$channels.AppendChild($group)
    return $group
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

function Add-MixerConsoleChannel([System.Xml.XmlDocument]$Console, [string]$ChannelUid) {
    $path = ([guid]$ChannelUid).ToString('N').ToUpperInvariant()
    $settings = $Console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelSettings"]')
    if ($null -ne $settings.SelectSingleNode('./Section[@path="' + $path + '"]')) { return }

    $order = -1
    foreach ($section in $settings.SelectNodes('./Section')) {
        $value = 0
        if ([int]::TryParse($section.SelectSingleNode('./Attributes').GetAttribute('order'), [ref]$value) -and $value -gt $order) {
            $order = $value
        }
    }
    $section = $Console.CreateElement('Section')
    $section.SetAttribute('path', $path)
    $attributes = $Console.CreateElement('Attributes')
    $attributes.SetAttribute('visible', '1')
    $attributes.SetAttribute('expanded', '0')
    $attributes.SetAttribute('order', [string]($order + 1))
    [void]$section.AppendChild($attributes)
    [void]$settings.AppendChild($section)

    $banks = $Console.SelectSingleNode('/MixerConsole/Attributes[@x_id="channelBanks"]')
    foreach ($bankName in @('ScreenBank', 'RemoteBank')) {
        $bank = $banks.SelectSingleNode('./ChannelShowHidePreset[@x_id="' + $bankName + '"]')
        if ($null -eq $bank) { continue }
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

function Get-InsertNames([System.Xml.XmlElement]$Channel) {
    $names = [System.Collections.Generic.List[string]]::new()
    foreach ($slot in $Channel.SelectNodes('./Attributes[@x_id="Inserts"]/Attributes[UID[@x_id="deviceClassID"]]')) {
        $device = $slot.SelectSingleNode('./Attributes[@x_id="deviceData"]')
        if ($null -ne $device -and $device.GetAttribute('name')) { $names.Add($device.GetAttribute('name')) }
    }
    return ($names -join ', ')
}

function Get-SendNames([System.Xml.XmlElement]$Channel) {
    $names = [System.Collections.Generic.List[string]]::new()
    foreach ($send in $Channel.SelectNodes('./Attributes[@x_id="Sends"]/Attributes[Connection[@x_id="destination"]]')) {
        $target = $send.SelectSingleNode('./Connection[@x_id="destination"]')
        if ($null -ne $target) {
            $state = if ($send.GetAttribute('bypass') -eq '1') { 'off' } else { 'on' }
            $names.Add(($target.GetAttribute('friendlyName') + ' (' + $state + ')'))
        }
    }
    return ($names -join ', ')
}

function Escape-Markdown([string]$Text) {
    return ($Text -replace '\|', '\|' -replace '[\r\n]+', ' ')
}

$baselineMap = Read-ArchiveMap $baselineData
$baselineMixer = ConvertFrom-StudioXml (Read-ArchiveText $baselineMap 'Devices/audiomixer.xml')
$mixBusSource = $baselineMixer.SelectSingleNode('/AudioMixer/Attributes[@x_id="channels"]/ChannelGroup[@name="AudioGroup"]/AudioGroupChannel[@label="MIX BUS"]')
if ($null -eq $mixBusSource) { throw 'Baseline template does not contain a MIX BUS channel to clone.' }

New-Item -ItemType Directory -Path $OutputDirectory | Out-Null
$sourceFiles = @(Get-ChildItem -LiteralPath $SourceDirectory -Filter '*.data' -File | Where-Object { $_.BaseName -notlike 'SU *' } | Sort-Object Name)
if ($sourceFiles.Count -eq 0) { throw "No personal Studio One templates found in $SourceDirectory" }
$reviewLinks = [System.Collections.Generic.List[string]]::new()
$preferenceLines = [System.Collections.Generic.List[string]]::new()

foreach ($sourceFile in $sourceFiles) {
    $originalName = $sourceFile.BaseName.Trim()
    $slug = ($originalName -replace '[^\p{L}\p{Nd}]+', '-').Trim('-').ToLowerInvariant()
    if (-not $slug) { $slug = 'template' }
    $folderName = 'SU-MIXBUS-' + $slug
    $destinationDirectory = Join-Path $OutputDirectory $folderName
    if (Test-Path -LiteralPath $destinationDirectory) { throw "Copy already exists: $destinationDirectory" }
    New-Item -ItemType Directory -Path $destinationDirectory | Out-Null

    $templateTitle = 'SU - ' + $originalName + ' - Mix Bus'
    $fileBase = 'SU - ' + $slug + ' - Mix Bus'
    $dataPath = Join-Path $destinationDirectory ($fileBase + '.data')
    $songPath = Join-Path $destinationDirectory ($fileBase + '.song')
    $descriptorPath = Join-Path $destinationDirectory ($fileBase + '.songtemplate')

    $map = Read-ArchiveMap $sourceFile.FullName
    $mixer = ConvertFrom-StudioXml (Read-ArchiveText $map 'Devices/audiomixer.xml')
    $channelsRoot = $mixer.SelectSingleNode('/AudioMixer/Attributes[@x_id="channels"]')
    $mainChannel = $channelsRoot.SelectSingleNode('./ChannelGroup[@name="AudioOutput"]/AudioOutputChannel[@label="Main"]')
    if ($null -eq $mainChannel) { throw "Main output missing in $($sourceFile.Name)" }
    $mainUid = $mainChannel.SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')

    $originalDestinations = @{}
    foreach ($group in $channelsRoot.SelectNodes('./ChannelGroup')) {
        if ($group.GetAttribute('name') -eq 'AudioOutput') { continue }
        foreach ($channel in $group.ChildNodes) {
            if ($channel.NodeType -ne [System.Xml.XmlNodeType]::Element) { continue }
            $uidNode = $channel.SelectSingleNode('./UID[@x_id="uniqueID"]')
            $connection = $channel.SelectSingleNode('./Connection[@x_id="destination"]')
            if ($null -ne $uidNode -and $null -ne $connection) {
                $originalDestinations[$uidNode.GetAttribute('uid')] = $connection.GetAttribute('friendlyName')
            }
        }
    }

    $audioGroups = Get-ChannelGroup $mixer 'AudioGroup' -Create
    $mixBus = $audioGroups.SelectSingleNode('./AudioGroupChannel[@label="MIX BUS"]')
    if ($null -eq $mixBus) {
        $mixBus = $mixer.ImportNode($mixBusSource, $true)
        $mixBus.SetAttribute('label', 'MIX BUS')
        $mixBus.SetAttribute('name', ('Channel{0:D2}' -f ($audioGroups.SelectNodes('./AudioGroupChannel').Count + 1)))
        $mixBus.SetAttribute('color', 'FF7777B7')
        foreach ($uidNode in $mixBus.SelectNodes('.//UID[@x_id="uniqueID"]')) {
            $uidNode.SetAttribute('uid', ([guid]::NewGuid().ToString('B').ToUpperInvariant()))
        }
        Set-ChannelDestination $mixBus $mainUid 'Main'
        [void]$audioGroups.AppendChild($mixBus)
    }
    $mixBusUid = $mixBus.SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
    Set-ChannelDestination $mixBus $mainUid 'Main'

    $console = ConvertFrom-StudioXml (Read-ArchiveText $map 'Devices/mixerconsole.xml')
    Add-MixerConsoleChannel $console $mixBusUid

    $excludeDirectMain = '(?i)(^|[\s_-])(print|reference|ref|cue)([\s_-]|$)'
    foreach ($group in $channelsRoot.SelectNodes('./ChannelGroup')) {
        if ($group.GetAttribute('name') -eq 'AudioOutput') { continue }
        foreach ($channel in $group.ChildNodes) {
            if ($channel.NodeType -ne [System.Xml.XmlNodeType]::Element) { continue }
            if ($channel.GetAttribute('label') -eq 'MIX BUS') { continue }
            $connection = $channel.SelectSingleNode('./Connection[@x_id="destination"]')
            if ($null -eq $connection -or $connection.GetAttribute('friendlyName') -ne 'Main') { continue }
            if ($channel.GetAttribute('label') -match $excludeDirectMain) { continue }
            Set-ChannelDestination $channel $mixBusUid 'MIX BUS'
        }
    }

    $channelByUid = @{}
    foreach ($group in $channelsRoot.SelectNodes('./ChannelGroup')) {
        if ($group.GetAttribute('name') -eq 'AudioOutput') { continue }
        foreach ($channel in $group.ChildNodes) {
            if ($channel.NodeType -ne [System.Xml.XmlNodeType]::Element) { continue }
            $uidNode = $channel.SelectSingleNode('./UID[@x_id="uniqueID"]')
            if ($null -ne $uidNode) { $channelByUid[$uidNode.GetAttribute('uid')] = $channel }
        }
    }
    foreach ($connection in $mixer.SelectNodes('//Connection[@objectID]')) {
        $objectId = $connection.GetAttribute('objectID')
        $slash = $objectId.IndexOf('/')
        if ($slash -lt 1) { throw "Invalid connection in $($sourceFile.Name): $objectId" }
        $targetUid = $objectId.Substring(0, $slash)
        $targetNode = $mixer.SelectSingleNode('/AudioMixer/Attributes[@x_id="channels"]/ChannelGroup/child::*[UID[@x_id="uniqueID" and @uid="' + $targetUid + '"]]')
        if ($null -eq $targetNode) { throw "Missing connection target in $($sourceFile.Name): $objectId" }
    }

    $meta = ConvertFrom-StudioXml (Read-ArchiveText $map 'metainfo.xml')
    $metaTitle = $meta.SelectSingleNode('/MetaInformation/Attribute[@id="Document:Title"]')
    if ($null -ne $metaTitle) { $metaTitle.SetAttribute('value', $templateTitle) }
    Set-ArchiveXml $map 'metainfo.xml' $meta
    Set-ArchiveXml $map 'Devices/audiomixer.xml' $mixer
    Set-ArchiveXml $map 'Devices/mixerconsole.xml' $console
    Save-ArchiveMap $map $dataPath
    Copy-Item -LiteralPath $dataPath -Destination $songPath

    $sourceDescriptorPath = Join-Path $SourceDirectory ($sourceFile.BaseName + '.songtemplate')
    if (Test-Path -LiteralPath $sourceDescriptorPath) {
        $descriptor = ConvertFrom-StudioXml (Get-Content -Raw -LiteralPath $sourceDescriptorPath)
    }
    else {
        $descriptor = [System.Xml.XmlDocument]::new()
        $descriptor.LoadXml('<DocumentTemplate><Attribute id="Document:Title" value=""/><Attribute id="Document:Description" value=""/><Attribute id="Document:Template" value=""/></DocumentTemplate>')
    }
    $titleAttribute = $descriptor.SelectSingleNode('/DocumentTemplate/Attribute[@id="Document:Title"]')
    $descriptionAttribute = $descriptor.SelectSingleNode('/DocumentTemplate/Attribute[@id="Document:Description"]')
    $dataAttribute = $descriptor.SelectSingleNode('/DocumentTemplate/Attribute[@id="Document:Template"]')
    if ($null -eq $titleAttribute -or $null -eq $descriptionAttribute -or $null -eq $dataAttribute) {
        throw "Template descriptor is missing required fields: $sourceDescriptorPath"
    }
    $titleAttribute.SetAttribute('value', $templateTitle)
    $descriptionAttribute.SetAttribute('value', 'Review copy of ' + $originalName + '. Adds a final MIX BUS before Main; existing nested routes and plugin settings are preserved. Studio One 4.6.2.')
    $dataAttribute.SetAttribute('value', ($fileBase + '.data'))
    [System.IO.File]::WriteAllText($descriptorPath, (ConvertTo-StudioXml $descriptor), $utf8)

    $rows = [System.Collections.Generic.List[string]]::new()
    foreach ($group in $channelsRoot.SelectNodes('./ChannelGroup')) {
        if ($group.GetAttribute('name') -eq 'AudioOutput') { continue }
        foreach ($channel in $group.ChildNodes) {
            if ($channel.NodeType -ne [System.Xml.XmlNodeType]::Element) { continue }
            $label = $channel.GetAttribute('label')
            if (-not $label) { continue }
            $uid = $channel.SelectSingleNode('./UID[@x_id="uniqueID"]').GetAttribute('uid')
            $connection = $channel.SelectSingleNode('./Connection[@x_id="destination"]')
            $newDestination = if ($null -ne $connection) { $connection.GetAttribute('friendlyName') } else { '—' }
            $oldDestination = if ($originalDestinations.ContainsKey($uid)) { $originalDestinations[$uid] } else { 'Created' }
            $route = if ($oldDestination -eq $newDestination) { $newDestination } else { $oldDestination + ' → ' + $newDestination }
            $rows.Add('| ' + (Escape-Markdown $label) + ' | ' + $group.GetAttribute('name') + ' | ' + (Escape-Markdown $route) + ' | ' + (Escape-Markdown (Get-InsertNames $channel)) + ' | ' + (Escape-Markdown (Get-SendNames $channel)) + ' |')
        }
    }
    $mainInserts = Get-InsertNames $mainChannel
    $readme = @"
# $templateTitle

Review copy derived from your installed Studio One template **$originalName**. The installed original template was not changed. This copy is for Studio One 4.6.2 and includes a `.song` project, `.data` archive, and `.songtemplate` descriptor.

## Changes made to this copy

- Added a neutral `MIX BUS` routed to Main.
- Routed every non-reference channel that previously fed Main through `MIX BUS`. Existing routes between vocals, instruments, group buses, and nested effect buses remain intact.
- Kept channels whose names identify them as print, reference, or cue paths direct to Main.
- Preserved existing inserts, sends, send enable states, plugin settings, input assignments, faders, pans, tempo, and key.

This makes the final mix bus easy to control while allowing vocal effect returns to bypass a vocal subgroup when their existing routing sends them there. All changes are routing-only; no audio was supplied for listening or level calibration.

## Observed channel organization

| Channel | Type | Route (before → after when changed) | Inserts | Sends |
| --- | --- | --- | --- | --- |
$($rows -join [Environment]::NewLine)

## Main output inserts

$mainInserts

## Use notes

Open the `.song` file directly for a working copy. Before recording or mixing, confirm the device inputs, installed plugins, reference/print routing, and the song's key and tempo. The original installed template remains available in Studio One.
"@
    [System.IO.File]::WriteAllText((Join-Path $destinationDirectory 'README.md'), $readme, $utf8)

    $reviewLinks.Add('- [' + $originalName + '](' + $folderName + '/README.md)')
    $groupNames = @($channelsRoot.SelectNodes('./ChannelGroup[@name="AudioGroup"]/*[@label]') | ForEach-Object { $_.GetAttribute('label') })
    $effectNames = @($channelsRoot.SelectNodes('./ChannelGroup[@name="AudioEffect"]/*[@label]') | ForEach-Object { $_.GetAttribute('label') })
    $trackNames = @($channelsRoot.SelectNodes('./ChannelGroup[@name="AudioTrack"]/*[@label]') | ForEach-Object { $_.GetAttribute('label') })
    $preferenceLines.Add('- **' + $originalName + '**: tracks ' + ($trackNames -join ', ') + '; group buses ' + ($groupNames -join ', ') + '; effect returns ' + ($effectNames -join ', ') + '.')
    Write-Output "Created routing copy: $destinationDirectory"
}

$preferenceDocument = @"
# What your Studio One templates show

This review covers the 11 custom templates installed in Studio One 4.6.2, using their saved mixer layouts, inserts, sends, and output routes. The source templates remain in the Studio One user folder. Each link opens a documented, routing-improved copy in this repository.

## Patterns carried into the SU baseline

- Separate lead, doubles, layers, and backing vocals so each role can be balanced independently.
- Use vocal group buses for dry vocal layers, with effect returns available as separate paths.
- Keep time-based effects on dedicated returns; your templates repeatedly use quarter, eighth, half, and sixteenth-note delays, along with rooms, plates, reverbs, wideners, and throws.
- Keep the original insert order and mix character in artist-specific variants. The routing copies below do not remove or reorder those plugins.
- Use a final `MIX BUS` before Main. Vocal FX returns can feed it directly, bypassing processing on a vocal subgroup; subgroup faders then control the dry vocal stem.

## Installed template reviews and improved copies

$($reviewLinks -join [Environment]::NewLine)

## Observed track and bus names

$($preferenceLines -join [Environment]::NewLine)

## Scope

No audio or vocal takes were included. These changes standardize the output path and document the installed structures; they do not judge the sonic quality of the saved chains or calibrate compressor, EQ, tuning, send, or master-bus settings.
"@
[System.IO.File]::WriteAllText((Join-Path $OutputDirectory 'README.md'), $preferenceDocument, $utf8)

Write-Output "Created review index: $(Join-Path $OutputDirectory 'README.md')"
