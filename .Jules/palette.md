## 2024-05-23 - Custom Button Accessibility
**Learning:** Custom buttons built with `GestureDetector` + `Container` are invisible to screen readers by default. They lack role, label, and action hints.
**Action:** Always wrap custom interactive widgets with `Semantics(button: true, label: '...', onTap: ...)` and consider using `ExcludeSemantics` for inner visual children to prevent redundant or confusing announcements.
