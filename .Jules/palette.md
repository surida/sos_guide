## 2024-05-23 - Accessibility for Gesture Detectors
**Learning:** `GestureDetector` is invisible to screen readers by default. Wrapping it in `Semantics` with `button: true`, `label`, and explicitly mapping `onTap`/`onLongPress` is crucial. Also, `excludeSemantics: true` on the parent is vital for composite widgets (Icon + Text) to prevent fragmented voiceover output.
**Action:** Always wrap custom actionable widgets in `Semantics` and verify that child semantics are excluded if the parent provides a comprehensive label. Use `hint` to explain hidden gestures like long-press.
