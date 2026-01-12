## 2024-05-22 - [Accessiblity: Explicit Semantics for GestureDetector]
**Learning:** Interactive components built with `GestureDetector` require explicit `Semantics` widget wrapping (specifically with `button: true`) to ensure proper screen reader accessibility, as `GestureDetector` does not convey role or action by default.
**Action:** When creating custom interactive widgets with `GestureDetector`, always wrap the child in `Semantics` with `button: true`, a descriptive `label`, and `hint` for secondary actions like long-press.
