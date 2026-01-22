## 2024-05-23 - Custom Button Semantics
**Learning:** `GestureDetector` based buttons are invisible to screen readers without explicit `Semantics` wrapping.
**Action:** Always wrap `GestureDetector` in `Semantics` with `button: true`, `label`, `excludeSemantics: true` (to hide child implementation details), and map all interaction callbacks (`onTap`, `onLongPress`).
