<!-- repo-map:no-verification -->
<!-- GENERATED FILE -- do not edit by hand.
     Regenerate with `repo-tools map`. -->

# Duplicate Symbols

> **Note:** Groups names OWN-exported by >=2 'src' files, by name only. Unlike CDG's create-dependency-graph.ts, this does NOT classify entries (TRUE_DUPLICATE / ALIAS_DELEGATION / ALLOWLISTED) or attach a category/public flag -- that needs AST body comparison this stage's flat export-name list does not carry. Every name below is a candidate for human triage, not a pre-sorted verdict.

> The classified lists (runtime, types) cover TypeScript only. This repository reads as csharp. The duplicates list above is the name-only grouping.

**Duplicated names**: 1

**Names in the census**: 180

## Names defined by two or more files

| Name | Defining files |
| --- | --- |
| `struct` | `src/WindowsMcp.Abstractions/Models/WindowFocusResult.cs`, `src/WindowsMcp/Services/ProcessLineage.cs`, `src/WindowsMcp/Services/WindowMatcher.cs` |
