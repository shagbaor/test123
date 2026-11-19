# Design System and UI Primitives

- Prefer app-owned widgets such as `AppButton`, `AppTextField`, `AppBottomSheet`, and `UnfocusWrapper` before reaching for raw Material equivalents.
- Use shared primitives to preserve behavior as well as visuals. Buttons carry disabled/loading states, text fields carry validation and password affordances, and modal shells encode common UX.
- Treat raw Material widgets as building blocks for new shared primitives, not the default choice for every feature screen.
- If a pattern appears in multiple features, extract or reuse a core widget instead of duplicating layout and styling logic.

## Example Uses

- Use `AppButton` for primary, secondary, destructive, and loading actions so
  button semantics stay consistent across the app.
- Use `AppTextField` when the screen needs validation, password visibility, or
  shared focus handling.
- Use `AppBottomSheet` when a sheet should share the same dismissal, padding,
  and shell behavior across features.
- Use `UnfocusWrapper` around forms or long pages that should dismiss the
  keyboard when the user taps outside an input.

## Rules

- Do not replace shared primitives with raw widgets just because a screen only
  needs them once.
- If a pattern needs special styling, extend the shared primitive rather than
  reimplementing the whole component tree.
- Keep custom UI logic close to the primitive that owns it so future scaffolds
  can reuse the same behavior automatically.
