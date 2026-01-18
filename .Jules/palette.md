## 2024-05-21 - Custom Gesture Detectors lack Accessibility
**Learning:** Interactive components built with `GestureDetector` (like `EmergencyCallButton`) are invisible to screen readers unless explicitly wrapped in `Semantics`.
**Action:** Always wrap `GestureDetector` custom buttons with `Semantics(button: true, label: ..., excludeSemantics: true)` to ensure they are discoverable and usable.
