# Shared Widget Boundary

- Use the feature folder for widgets that belong to one feature only.
- Use `lib/core/widget` for widgets that should be reused across the app.
- Keep local, one-off widgets private inside the page file when they are short and unlikely to be reused.

## Multi-Role Widget Considerations

Vorapicks serves three user types (Buyer, Seller, Rider). Widget organization must account for role-awareness:

- **Role-specific widgets** (e.g., `RiderDeliveryCard`, `SellerInventoryRow`) belong in their **feature folder**, not core.
- **Role-agnostic widgets** (e.g., `AppButton`, `AppTextField`) stay in **core** regardless of which roles use them.
- **Role-adaptive widgets** that change appearance based on `currentRoleProvider` should live in the **feature folder** if the adaptation is feature-specific, or in **core** if the adaptation pattern is reused across features.

### Example: Role-Adaptive Widget in Feature

```dart
// features/dashboard/presentation/widgets/role_dashboard_header.dart
class RoleDashboardHeader extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentRoleProvider);
    return Text(_titleForRole(role));
  }
}
```

## Boundary Heuristics

- Put a widget in the feature folder when:
  - it is only used by one feature
  - it depends on feature-specific models or state
  - it would not make sense outside that module boundary
  - it is role-specific (e.g., only for riders, only for sellers)
- Put a widget in `lib/core/widget` when:
  - multiple features will use it
  - it encodes app-wide behavior like buttons, fields, notifications, sheets, scrolling wrappers, or focus management
  - it represents a design-system primitive rather than a feature screen piece
- Keep it private in the page file when:
  - it is a tiny helper
  - it only exists to make the main page easier to read
  - it would be more noise than value in a shared folder

## Example Boundaries

- `AppButton`, `AppTextField`, `AppBottomSheet`, `AppNotification`, `AppResponsiveScroller`, and `UnfocusWrapper` belong in the core layer.
- `ActivityFilterSection`, `SettingsSecurityRow`, or `ProfileHeader` belong in a feature folder if only that feature uses them.
- `RiderDeliveryCard`, `SellerInventoryRow`, `BuyerOrderSummary` belong in their respective **role-exclusive feature folders**.
- `_EmptyStateMessage` or `_SectionDivider` can stay private inside the page when they are only helping that one screen stay readable.

## Rules

- Do not promote a widget to the core layer just because it looks neat.
- Do not leave obviously shared widgets duplicated across features.
- When a widget starts appearing in multiple places, move it once and reuse it.
- Keep the architecture readable: local first, feature second, core when shared.
- Do NOT create `lib/core/widget/buyer/`, `lib/core/widget/seller/`, `lib/core/widget/rider/` subfolders. Role-specific widgets belong in feature folders.

<!-- samdev migrate start: skills/shared_widget_boundary.md -->
## Samdev template additions

- Source: `templates/ai/skills/shared_widget_boundary.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

- Keep local, one-off widgets private inside the page file when they are short
  and unlikely to be reused.

  - it encodes app-wide behavior like buttons, fields, notifications, sheets,
    scrolling wrappers, or focus management

- `AppButton`, `AppTextField`, `AppBottomSheet`, `AppNotification`,
  `AppResponsiveScroller`, and `UnfocusWrapper` belong in the core layer.
- `ActivityFilterSection`, `SettingsSecurityRow`, or `ProfileHeader` belong in a
  feature folder if only that feature uses them.
- `_EmptyStateMessage` or `_SectionDivider` can stay private inside the page
  when they are only helping that one screen stay readable.

<!-- samdev migrate end: skills/shared_widget_boundary.md -->
