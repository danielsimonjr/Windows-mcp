# create-dependency-graph

Node dev utility. It scans a project and writes dependency documentation:

- `docs/architecture/DEPENDENCY_GRAPH.md` (human-readable)
- `docs/architecture/dependency-graph.json` (machine-readable)
- `docs/architecture/dependency-graph.yaml` (compact)

It understands TypeScript and C# code bases. Language detection is automatic; force a mode with
`--lang`.

## Run it

From the repository root:

```bash
npx tsx tools/create-dependency-graph/create-dependency-graph.ts --lang=csharp
```

Or build once and run the compiled output:

```bash
cd tools/create-dependency-graph
npm install
npm run build:ts               # tsc -> dist/
npm start                      # node dist/create-dependency-graph.js
npm run build:exe              # also builds create-dependency-graph.exe (pkg, node22-win-x64)
```

## Options

| Option | Meaning |
|---|---|
| `--root=<path>` or a positional path | Project root (default: current directory) |
| `--lang=auto\|typescript\|csharp` | Language mode (default: `auto`) |
| `--include-tests` / `-t` | Include test files (TypeScript only) |
| `--help` / `-h` | Show usage |

## Notes

- The committed reports in `docs/architecture/` are regenerated with `repo-tools map` (2.8.0 or
  newer). Use this tool for ad-hoc graphs; `repo-tools map` writes the committed set.
- Dependabot covers this directory's npm dependencies (entry `/tools/create-dependency-graph`
  in `.github/dependabot.yml`).
