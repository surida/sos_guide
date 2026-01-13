## 2024-05-22 - Accessibility of Custom Gesture Buttons
**Learning:** Flutter's `GestureDetector` does not expose semantic information (like role or actions) to screen readers by default. Long-press actions on interactive elements must be exposed to screen readers using the `hint` property of the `Semantics` widget.
**Action:** Always wrap interactive `GestureDetector` widgets in `Semantics` with `button: true`, a descriptive `label`, and if applicable, a `hint` describing alternative actions like long-press.
