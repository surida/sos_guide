## 2024-05-23 - Accessibility of GestureDetector
**Learning:** `GestureDetector` widgets in this codebase often lack semantics, making them invisible to screen readers. Interactive elements like the SOS button require explicit `Semantics` wrapping with `button: true` and mirrored callbacks (`onTap`, `onLongPress`) to be accessible.
**Action:** When identifying `GestureDetector` used as a button, always wrap it in `Semantics` and mirror the callbacks.
