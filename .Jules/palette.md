# Palette's Journal

## 2026-05-21 - Emergency Buttons Must Speak and React
**Learning:** Custom buttons (using `GestureDetector` on `Container`) in critical apps often fail two tests: they are invisible to screen readers (no semantic "Button" role) and provide no tactile/visual feedback (no ripple). In a panic situation, users need confirmation that they pressed the button.
**Action:** Always prefer `FloatingActionButton` or `Material` + `InkWell` for actionable elements. If custom styling is needed, ensure `Semantics` are added and `InkWell` is used for the ripple effect.
