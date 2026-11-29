---
name: version-bump
description: Bump the version of the C# server, rebuild and record the committed bundle, and prepare the marketplace entry for a release
disable-model-invocation: true
---

# Version Bump

Bump the project version and prepare a release of the committed bundle.
The plugin runs `bundle/WindowsMcp.exe` from a per-version cache clone. A release is a new bundle and a new version in two manifests.

## Steps

1. Read the current version from `<Version>` in `Directory.Build.props`.
2. Ask the user for the bump type: patch (0.0.x), minor (0.x.0) or major (x.0.0).
3. Write the new version in `<Version>` in `Directory.Build.props`.
4. Write the same version in `.claude-plugin/plugin.json`. The test class `ServerInfoTests` fails when the two versions differ.
5. Add a heading for the new version in `CHANGELOG.md`. Move the `[Unreleased]` entries under it.
6. Build the single-file exe:
   ```
   dotnet publish src/WindowsMcp -c Release -o dist -r win-x64 --self-contained -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true
   ```
7. Copy `dist/WindowsMcp.exe` over the committed `bundle/WindowsMcp.exe`.
8. Record the bundle: `pwsh -NoProfile -File scripts/check-bundle-content.ps1 -Write`. CI fails until `bundle/WindowsMcp.manifest.json` matches the bundle and the sources.
9. Run `dotnet test --filter "Category!=UIAutomation"`.
10. Commit `Directory.Build.props`, `.claude-plugin/plugin.json`, `CHANGELOG.md`, `bundle/WindowsMcp.exe` and `bundle/WindowsMcp.manifest.json` in one commit. Push.
11. Write the new version in the `windows-mcp` entry of `~/Github/skills/.claude-plugin/marketplace.json`. An unchanged version stops the marketplace update. Commit and push that repository.
12. Run `claude plugin marketplace update local-marketplace`.
13. Tell the user to run `/kill-plugins` and then `/reload-plugins`.
14. Verify the deploy: the `ExecutablePath` of the running `WindowsMcp.exe` names the new `<version>` cache folder.

Do not tag or publish a release without the approval of the user.
