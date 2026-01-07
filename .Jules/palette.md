## 2024-05-23 - Accessibility of Custom Widgets
**Learning:** Flutter's `GestureDetector` + `Container` pattern is invisible to screen readers as a button unless explicitly wrapped in `Semantics`.
**Action:** When building custom buttons without `Material` components (like `ElevatedButton`), always wrap with `Semantics(button: true, label: '...', onTap: ...)` to ensure the action is discoverable and executable by accessibility services. Use `excludeSemantics: true` to prevent inner text from creating noise.
