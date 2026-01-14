# Palette's Journal

## 2024-05-22 - GestureDetector Accessibility
**Learning:** Flutter's `GestureDetector` does not automatically export semantics for screen readers, unlike `InkWell` or `MaterialButton`. Long-press actions are invisible to accessibility tools without explicit hints.
**Action:** Wrap every `GestureDetector` in `Semantics` with `button: true`, matching `onTap`/`onLongPress` callbacks, and use `hint` to explain secondary actions.
