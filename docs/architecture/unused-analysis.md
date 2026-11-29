<!-- repo-map:no-verification -->
<!-- GENERATED FILE -- do not edit by hand.
     Regenerate with `repo-tools map`. -->

# Unused Files and Exports Analysis

## Summary

- **Files with no in-repo importer**: 0
- **Dormant files**: 19
  - **Orphaned (reachable from nothing)**: 0
  - **Test-only (only a test reaches them)**: 19
- **Potentially unused exports**: 2
  - **Unreferenced anywhere**: 1
  - **Referenced in their own module**: 1
  - **Not classified**: 0

## Caveats

- A literal relative `import(...)` is a graph edge. A runtime call is a namespace use (`*`), so the exports of that file count as used. A type-position `import(...).Name` counts only `Name`, and `typeof import(...)` counts none. A dynamic import built from a variable or a template, and other runtime loads (e.g. `new Worker(path)`), are still invisible -- a file or export reached ONLY through one of those is reported as no-importer/unreferenced even though it may be live.
- `noImporterFiles` is NOT a deletion-candidate list. A file with zero in-repo importers is expected, not suspicious, for: a standalone script invoked directly (e.g. a smoketest run via `node script.mjs`, never `import`ed by anything), or a build/lint config file loaded by its own tool rather than by source code (e.g. `eslint.config.mjs`, read by eslint itself). Cross-check against package.json scripts / tool configs before treating any entry here as dead.
- Only NAMED exports are analysed (`FileNode.exports` carries named exports only) -- `export default` usage is not checked here.
- The split of exports into `referencedInModule` and `unreferencedAnywhere` is a TEXT-LEVEL heuristic. The analysis counts whole-identifier occurrences in the source of the defining file, minus the declaration site itself. The count is not an AST reference count. The analysis can over-count a name that also appears in a string literal or comment. When the source text cannot be read (no `RepoGraph.root_path`, or the file is missing), the export lands in `unclassifiedExports`. The analysis does not guess a bucket for it.
- `unreferencedAnywhereNotes`'s dynamic-import check (`_dynamic_import_referrers`) only sees `import(...)` calls with a LITERAL string specifier. A dynamic import built from a variable or template literal (e.g. `import(`./cmds/${name}.js`)`, a command-dispatcher pattern) is invisible to it -- 'found none' in a note means no LITERAL match was found, NOT that nothing imports the file.
- In this language, an import names a namespace, not the symbols that it brings in (C#'s `using App.Hosting;`). The import edges therefore cannot show the use of one symbol. Usage here is a whole-identifier text search across every scanned file instead. The search is the same class of TEXT-LEVEL heuristic as the `referencedInModule` split above. The limit is the same: a name in the comment or string literal of another file counts as a use. The search is conservative. It UNDER-reports dead code and never invents it. That direction is safe for a list whose entries read as deletion candidates. Neither the import edges nor the text search can see a type that only reflection reaches (`Activator.CreateInstance`, DI-by-convention) or that only a .csproj/XAML file names.

## Dormant files: orphaned

Source files that no root and no test reaches. Verify each one before you delete it.

_None._

## Dormant files: test-only

Source files that only a test reaches. They ship nothing, but a test uses them.

- `src/WindowsMcp/ToolErrors.cs`
- `src/WindowsMcp/Tools/DiskTools.cs`
- `src/WindowsMcp/Tools/FileTools.cs`
- `src/WindowsMcp/Tools/InputTools.cs`
- `src/WindowsMcp/Tools/IntegrityTools.cs`
- `src/WindowsMcp/Tools/NetworkTools.cs`
- `src/WindowsMcp/Tools/ProcessTools.cs`
- `src/WindowsMcp/Tools/RegistryTools.cs`
- `src/WindowsMcp/Tools/ScreenTools.cs`
- `src/WindowsMcp/Tools/SecurityTools.cs`
- `src/WindowsMcp/Tools/ShellTools.cs`
- `src/WindowsMcp/Tools/StartupTools.cs`
- `src/WindowsMcp/Tools/StorageTools.cs`
- `src/WindowsMcp/Tools/SystemTools.cs`
- `src/WindowsMcp/Tools/UIAutomationTools.cs`
- `src/WindowsMcp/Tools/UsnTools.cs`
- `src/WindowsMcp/Tools/WatchTools.cs`
- `src/WindowsMcp/Tools/WebTools.cs`
- `src/WindowsMcp/Tools/WindowTools.cs`

## Files with no in-repo importer

No file of this repository imports these files. Do not use the list as a deletion list.

_None._

## Exports unreferenced anywhere

No other file imports these names, and their own module does not use them.

- `src/WindowsMcp.Abstractions/Models/SystemDtos.cs`: `WmiResultDto`

### Notes

- `src/WindowsMcp.Abstractions/Models/SystemDtos.cs` `WmiResultDto`: Checked for a dynamic import() call with a LITERAL string specifier resolving to 'src/WindowsMcp.Abstractions/Models/SystemDtos.cs' across the whole repo and found none. This scan can only see import() calls with a literal string specifier -- a dynamic import built from a variable or template literal (e.g. import(`./cmds/${name}.js`)) is invisible to it, so 'found none' means no LITERAL match was found, NOT that nothing imports this. 'WmiResultDto' may still be consumed via such a call. Also verify against consumption this scan cannot see at all (docs examples, published API surface, a runtime-built path/`new Worker(...)`) before deleting.

## Exports referenced in their own module

No other file imports these names, but their own module uses them.

- `src/WindowsMcp.Abstractions/Models/StorageDtos.cs`: `ReliabilityInfo`

## Exports not classified

The analysis could not read the source of these names.

_None._
