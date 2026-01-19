## 2024-05-23 - Accessible GestureDetector Pattern
**Learning:** `GestureDetector` widgets are used for critical interactions (like SOS) but lack semantic information, making them invisible to screen readers.
**Action:** Always wrap `GestureDetector` in `Semantics` with `button: true`, a descriptive `label`, and explicitly mapped `onTap`/`onLongPress` callbacks.
