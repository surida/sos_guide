## 2024-05-22 - Missing Semantics on Custom Buttons
**Learning:** Custom buttons built with `GestureDetector` + `Container` are completely invisible to screen readers unless wrapped in `Semantics`. `onLongPress` functionality is also hidden without a `hint`.
**Action:** Audit all `GestureDetector` usages. Always wrap in `Semantics(button: true, label: "...", onTap: ...)` and use `hint` for secondary actions like long-press.
