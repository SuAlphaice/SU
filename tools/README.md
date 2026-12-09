# Local Studio One tools

The two Studio One MCP implementations are separate upstream projects. Their current Windows / Studio One 4.6.2 edits are preserved as reviewable patches in the compatibility task.

- NeanderthalMan/studio-one-mcp: https://github.com/NeanderthalMan/studio-one-mcp, base revision 96ccd69
- tiwadara/StudioOneMcp: https://github.com/tiwadara/StudioOneMcp, base revision 6b76d0f

Clone each upstream repository here, check out its base revision, then apply the matching patch under tasks/studio-one-mcp-compatibility/patches.

The upstream source code and .git data are intentionally excluded from this SU repository. The compatibility patches are not live-verified in Studio One; read the task notes for remaining checks before installing either bridge.
