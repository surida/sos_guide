## 2026-05-24 - Semantics in Custom Gestures
**Learning:** Custom interactive widgets built with `GestureDetector` (like `EmergencyCallButton`) are invisible to screen readers unless explicitly wrapped in `Semantics`.
**Action:** Always wrap `GestureDetector` with `Semantics(button: true, label: '...', hint: '...')` for interactive elements that are not standard Flutter buttons.
