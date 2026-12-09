# Local compatibility patches

These patches preserve the Windows / Studio One 4.6.2 source edits without copying the upstream repositories or their Git histories into the public SU project.

## Base revisions

- Node bridge: NeanderthalMan/studio-one-mcp at 96ccd69
- Python/MIDI bridge: tiwadara/StudioOneMcp at 6b76d0f

## Apply

From the SU repo root, clone each upstream project and check out the matching base revision:

    git clone https://github.com/NeanderthalMan/studio-one-mcp.git tools/studio-one-mcp
    git -C tools/studio-one-mcp checkout --detach 96ccd69

    git clone https://github.com/tiwadara/StudioOneMcp.git tools/StudioOneMcp
    git -C tools/StudioOneMcp checkout --detach 6b76d0f

The patch payloads are base64-encoded so their original line endings and context whitespace remain intact in Git. Decode and apply them from the SU repo root:

    $nodeBytes = [Convert]::FromBase64String((Get-Content 'tasks/studio-one-mcp-compatibility/patches/node-studio-one-v4-windows.patch.b64' -Raw))
    [IO.File]::WriteAllBytes('tasks/studio-one-mcp-compatibility/patches/node-decoded.patch', $nodeBytes)
    git -C tools/studio-one-mcp apply ../../tasks/studio-one-mcp-compatibility/patches/node-decoded.patch

    $midiBytes = [Convert]::FromBase64String((Get-Content 'tasks/studio-one-mcp-compatibility/patches/python-midi-studio-one-v4-windows.patch.b64' -Raw))
    [IO.File]::WriteAllBytes('tasks/studio-one-mcp-compatibility/patches/midi-decoded.patch', $midiBytes)
    git -C tools/StudioOneMcp apply ../../tasks/studio-one-mcp-compatibility/patches/midi-decoded.patch

Afterward, remove the temporary decoded files from the patches folder.

The patches record local compatibility work only. They do not establish live support; see the task plan and findings in this folder.
