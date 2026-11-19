# Feedback, Modals, and Page Shells

- Prefer app-owned feedback primitives such as the `overlay_support`-backed `AppNotification` instead of `ScaffoldMessenger` or ad hoc snack bars.
- Prefer shared modal helpers like `context.showBottomSheet(...)` and shared shells like `AppBottomSheet` instead of calling `showModalBottomSheet` directly in feature code.
- Use wrappers like `AppResponsiveScroller`, and `UnfocusWrapper` for repeated page behavior instead of re-implementing the same shell logic.
- Shared page chrome should stay lightweight and composable; prefer inline rows or small local widgets unless a pattern is clearly repeated.
- Keep transient UX behavior centralized so improvements to notifications, modals, backgrounds, and page shells propagate across the app.

## Example Scenarios

- Use `AppNotification` for success, error, and warning banners that should
  overlay the current page.
- Use `AppBottomSheet` for reusable action sheets, confirmations, and selection
  flows.
- Use `AppResponsiveScroller` when a page needs consistent scroll behavior and
  keyboard dismissal without rebuilding the same shell every time.

## Rules

- Do not fall back to raw snack bars when the app-owned notification API exists.
- Do not build a new sheet shell for every feature unless the UX truly differs.
- Keep repeated UX scaffolding in the core layer so the generator can reuse it
  across pages and features.
