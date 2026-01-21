# Palette's Journal

## 2026-05-23 - Interactive Elements & Semantics
**Learning:** `GestureDetector` creates inaccessible tap targets by default as it lacks inherent semantic information (role, label, actions).
**Action:** Always wrap `GestureDetector` in `Semantics` with `button: true` (or appropriate role) and explicitly map `onTap`/`onLongPress` to semantic actions. Use `excludeSemantics: true` on children to prevent cluttered announcements if a clear label is provided on the parent.
