# Feature Module Structure

- Feature folders are `snake_case`.
- Use `models`, `presentation`, and `repo`.
- `presentation` may contain `pages`, `providers`, `widgets`, and `sheets`.
- Keep feature-specific logic inside the feature folder unless it is genuinely reusable across modules.

## Multi-Role Feature Organization

Vorapicks serves three user types (Buyer, Seller, Rider). Features are organized by **concept**, not by role:

- **NEVER** create `features/buyer/`, `features/seller/`, `features/rider/` folders.
- Features are named by what they do: `orders`, `delivery_management`, `inventory`, `dashboard`.
- Role-exclusive features are protected at the route level with `RoleGuard`.
- Shared features (auth, profile, settings) work for all roles and adapt internally.

### Feature Types

**Shared Features** (all roles use them):
```
features/
  auth/           # Login, onboarding, role selection
  dashboard/      # Role-aware dashboard (adapts content per role)
  profile/        # User profile (shared)
  settings/       # App settings + role switcher
  orders/         # Orders (role-specific endpoints, same feature)
```

**Role-Exclusive Features** (guarded routes):
```
features/
  delivery_management/  # Rider-only (RoleGuard: {UserRole.rider})
  inventory/            # Seller-only (RoleGuard: {UserRole.seller})
  buyer_orders/         # Buyer-only (RoleGuard: {UserRole.buyer})
```

## Canonical Layout

```text
lib/features/settings/
  models/
    settings_state.dart
  presentation/
    pages/
      settings_page.dart
      privacy_page.dart
    providers/
      settings_notifier.dart
    widgets/
    sheets/
  repo/
    settings_repo.dart
    settings_repo_impl.dart
```

## What To Put Where

- `models/` holds state objects, DTO-like models, and feature-local value types.
- `presentation/pages/` holds screens and page shells.
- `presentation/providers/` holds Riverpod notifiers and page state wiring.
- `presentation/widgets/` holds reusable widgets that belong only to the feature.
- `presentation/sheets/` holds bottom sheets or dialogs that belong only to the feature.
- `repo/` holds the feature-level repository interface and implementation.

## Command Mapping

- Use `samdev scaffold feature --name settings` when the feature needs its own boundary, shared repository, and first routed screen.
- Use `samdev scaffold page --feature settings --name privacy --with-notifier` when the feature already exists and you want another page inside it.
- Use `samdev scaffold repo --feature settings --name settings` only when the feature later needs a shared repository and the scaffolded page should start using it.

## Rules

- Do not create page-local repos.
- Do not move unrelated UI primitives into feature folders unless the feature actually reuses them.
- Prefer one shared repo per feature rather than one repo per screen.
- If a widget starts feeling reusable across multiple features, move it into the core widget layer instead of duplicating it.
- Do NOT create per-role feature folders. Organize by concept, guard by role.
- Role-exclusive features should still follow the same canonical layout.

<!-- samdev migrate start: skills/feature_module_structure.md -->
## Samdev template additions

- Source: `templates/ai/skills/feature_module_structure.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

- Feature folders are `snake_case` under `lib/features/`.
- Each feature owns its models, data layer, and presentation.
- Keep feature-specific logic inside the feature folder unless it is genuinely
  reusable across modules.

lib/features/activity_feed/
  dtos/
    activity_item_dto.dart
    activity_item.dart
    feed_state.dart
      activity_feed_page.dart
      item_details_page.dart
      feed_notifier.dart
      feed_state.dart
      activity_card.dart
      feed_empty_state.dart
      filter_sheet.dart
      share_sheet.dart
    activity_feed_repo.dart
    activity_feed_repo_impl.dart

### `models/` — domain objects

Holds pure Dart classes that represent the feature's business entities and state
objects. These are the types your notifiers and pages consume. They know nothing
about JSON or API shapes.

```dart
// models/activity_item.dart
class ActivityItem {
  const ActivityItem({required this.id, required this.title, this.subtitle});
  final String id;
  final String title;
  final String? subtitle;
}

### `dtos/` — API JSON data transfer objects

Holds serialization-focused classes that map 1:1 to API JSON shapes. Each DTO
exposes `fromJson`/`toJson` and a `toDomain()` method that converts to the
corresponding domain model. Keep DTOs separate from models so the domain layer
stays clean.

```dart
// dtos/activity_item_dto.dart
class ActivityItemDto {
  const ActivityItemDto({required this.id, required this.title, this.subtitle});

  factory ActivityItemDto.fromJson(Map<String, dynamic> json) =>
      ActivityItemDto(
        id: json['id'] as String,
        title: json['title'] as String,
        subtitle: json['subtitle'] as String?,
      );

  final String id;
  final String title;
  final String? subtitle;

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'subtitle': subtitle};

  ActivityItem toDomain() => ActivityItem(id: id, title: title, subtitle: subtitle);
}

Pattern: `lib/features/<feature>/dtos/<thing>_dto.dart`.

### `presentation/pages/` — screens and page shells

Each page is a single screen. Pages watch providers; they do not own business
logic.

### `presentation/providers/` — Riverpod notifiers and state

Holds `AsyncNotifier`, `Notifier`, or `StateNotifier` classes and their
Riverpod provider declarations. State classes that are tightly coupled to a
notifier can live here too.

### `presentation/widgets/` — feature-local reusable widgets

Widgets that belong only to this feature. If a widget starts being used by
multiple features, move it to `lib/core/widget/`.

### `presentation/sheets/` — feature-local bottom sheets

Bottom sheets and modal dialogs scoped to the feature. Use `AppBottomSheet` as
the shell for consistent dismissal and padding.

```dart
// sheets/filter_sheet.dart
class FilterSheet extends ConsumerWidget {
  // ...
}

### `repo/` — repository interface and implementation

The abstract repo contract and its concrete implementation. The interface lives
in `repo/<name>_repo.dart`; the implementation in `repo/<name>_repo_impl.dart`.
DTOs-to-domain conversion happens inside the impl.

## Step-by-Step Feature Creation Recipe

Create files in this order so each layer compiles against its dependencies:

1. **`models/`** — define domain objects and state types first.
2. **`dtos/`** — create JSON DTOs with `fromJson`/`toJson`/`toDomain()`.
3. **`repo/` interface** — write the abstract repository contract referencing
   domain models.
4. **`repo/` impl** — implement the interface using DTOs for API calls.
5. **`presentation/providers/`** — create notifiers and state wiring that depend
   on the repo interface.
6. **`presentation/pages/`** — build screens that watch the providers.
7. **`presentation/widgets/`** — extract reusable pieces from pages.
8. **`presentation/sheets/`** — add bottom sheets as needed.
9. **Route registration** — annotate pages with `@RoutePage()` and ensure the
   router picks them up via markers.

- Use `samdev scaffold feature --name <name>` when the feature needs its own
  boundary, shared repository, and first routed screen.
- Use `samdev scaffold page --feature <name> --name <page> --with-notifier`
  when the feature already exists and you want another page inside it.
- Use `samdev scaffold repo --feature <name> --name <repo>` only when the
  feature later needs a shared repository and the scaffolded page should start
  using it.

## Multi-Role Apps

**NEVER create per-role folders.** Do not split features by role
(`features/buyer/`, `features/seller/`, `features/admin/`). Roles are a runtime
concern, not a folder concern. Use role-based route guards and conditional UI
within shared features instead. See the `multi_role_architecture` skill for
patterns.

- Do not create page-local repos; prefer one shared repo per feature.
- Do not move unrelated UI primitives into feature folders unless the feature
  actually reuses them.
- Keep DTOs in `dtos/`, not mixed into `models/`. Domain models should not know
  about JSON serialization.
- If a widget starts feeling reusable across multiple features, move it into
  `lib/core/widget/` instead of duplicating it.
- Sheet widgets live under `presentation/sheets/`, not inside `widgets/`.

<!-- samdev migrate end: skills/feature_module_structure.md -->
