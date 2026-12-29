# Testing & Inspection Tools — Design Plan

**Date**: 2026-03-07
**Target Version**: ~~0.5.0~~ superseded — these tools shipped with the C# server (v0.2.0+).
**Scope**: 10 new MCP tools + 1 shared helper
**Status (2026-12-28)**: 8 of 10 tools shipped (each strike carries its commit). Still open:
Compare-Screenshot and Record-Replay.

## Element Lookup Strategy

~~All tools that target a UI element use **text search** as primary lookup (matching element Name) with **coordinates** as fallback. Text search is more stable than label indices which change between State-Tool calls.~~ (done, 0b3ff2f — the current model is `find_element` by text, which returns element IDs.)

~~Shared helper `find_control_by_search(search)` returns raw `uiautomation.Control` for pattern access.
Coordinate lookup uses `uiautomation.ControlFromPoint(x, y)`.~~ (done, 0b3ff2f — replaced by element-ID lookup in `src/WindowsMcp/Tools/UIAutomationTools.cs`: `find_element` → `get_element` / `get_text` / `assert_element` / `interact_element`.)

## Tools

### Phase 1 — Foundation

~~**1. Get-Element-Property-Tool**~~ (done, 0b3ff2f — now `get_element`, keyed by the `element_id` that `find_element` returns)
- Params: `search: str`, `loc: tuple[int,int] = None`
- Reads: Name, ControlType, IsEnabled, IsOffscreen, BoundingRectangle, IsKeyboardFocusable
- Patterns: ValuePattern, TogglePattern, SelectionItemPattern, RangeValuePattern
- Returns: formatted property string

~~**2. Get-Text-Tool**~~ (done, 0b3ff2f — now `get_text`)
- Params: `search: str`, `loc: tuple[int,int] = None`
- Priority: ValuePattern.Value → Name → LegacyIAccessible.Value
- Returns: text content string

~~**3. Assert-Element-Tool**~~ (done, 0b3ff2f, extended by PR #10 — now `assert_element`)
- Params: `search: str`, `property: str`, `expected: str`, `loc: tuple[int,int] = None`
- Properties: exists, enabled, disabled, checked, unchecked, value, name, visible, focused
- Returns: "PASS: ..." or "FAIL: expected X, got Y"

### Phase 2 — Pattern Interaction

~~**4. Checkbox-Toggle-Tool**~~ (done, 0b3ff2f — now `interact_element` with `action:"toggle"`)
- Params: `search: str`, `loc: tuple[int,int] = None`, `target_state: Literal["on","off","toggle"] = "toggle"`
- Uses TogglePattern, click fallback
- Returns: before/after state

~~**5. Select-Option-Tool**~~ (done, 0b3ff2f — now `interact_element` with `action:"select"`)
- Params: `search: str`, `option: str`, `loc: tuple[int,int] = None`
- Uses ExpandCollapsePattern + SelectionItemPattern, click fallback
- Returns: confirmation

~~**6. Focus-Tool**~~ (done, 0b3ff2f / e9584a2 — now `interact_element` with `action:"focus"`, plus the window-level `focus` tool)
- Params: `search: str`, `loc: tuple[int,int] = None`
- Calls control.SetFocus()
- Returns: confirmation with element details

### Phase 3 — Independent Tools

~~**7. Hover-Tool**~~ (done, e2f888e — now the `hover` input tool: `x`, `y`, `duration_ms`)
- Params: `loc: tuple[int, int]`, `duration: float = 1.0`
- Moves cursor, holds position, reports element under cursor
- Returns: element name (useful for tooltips)

**8. Compare-Screenshot-Tool** — OPEN, not yet implemented
- Params: `baseline: string` (file path), `region: ScreenRegion? = null`, `threshold: double = 5.0`
- Pixel comparison through the existing `ScreenshotService` (SkiaSharp +
  System.Drawing, `src/WindowsMcp/Services/ScreenshotService.cs`); saves the baseline file if
  none exists
- Returns: "MATCH (diff: X%)" or "MISMATCH (diff: X%)"
- Lands as a method in `src/WindowsMcp/Tools/ScreenTools.cs` behind a service interface, with
  unit tests under `tests/WindowsMcp.Tests/`. No new NuGet package.

### Phase 4 — Complex Tools

~~**9. Get-Table-Tool**~~ (done, 0b3ff2f — now `get_table`, GridPattern over an `element_id`)
- Params: `search: str`, `loc: tuple[int,int] = None`, `max_rows: int = 50`
- Uses GridPattern, fallback to child traversal
- Returns: markdown table

**10. Record-Replay-Tool** — OPEN, not yet implemented
- Params: `action: string` (`replay` | `save` | `load` | `list`), `name: string? = null`,
  `steps: object[]? = null`
- Steps use current MCP tool names: `{"tool": "click", "params": {"x": 100, "y": 200}}`
- Recordings are JSON files under a configurable directory (config/env; no hard-coded path)
- Returns: execution results

## Implementation Order

| Phase | Tools | Status (2026-12-28) |
|-------|-------|------------|
| 1 | ~~find_control helper, Get-Element-Property, Get-Text, Assert-Element~~ | done, 0b3ff2f (`find_element`, `get_element`, `get_text`, `assert_element`) |
| 2 | ~~Checkbox-Toggle, Select-Option, Focus~~ | done, 0b3ff2f (`interact_element`), e9584a2 (`focus`) |
| 3 | ~~Hover~~; Compare-Screenshot | ~~done, e2f888e (`hover`)~~; Compare-Screenshot still open |
| 4 | ~~Get-Table~~; Record-Replay | ~~done, 0b3ff2f (`get_table`)~~; Record-Replay still open |

## No New Dependencies

~~All tools use existing: uiautomation, PIL, pyautogui, humancursor, json (stdlib).~~ (superseded with the C# rewrite.)
Compare-Screenshot reuses the server's existing imaging stack (SkiaSharp + System.Drawing in
`ScreenshotService`); Record-Replay stores JSON with the standard library. No new NuGet package
is required for either open tool.
