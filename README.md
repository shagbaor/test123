# Vorapicks

Opinionated Flutter starter template with:

- `flutter_riverpod`
- `get_it` + `injectable`
- `auto_route`
- `dio`
- `lean_builder`
- FlutterGen for typed assets and fonts
- repo-local scaffolding
- cross-editor AI guidance sync

## What ships in the starter

- Unified app flow resolver for startup and protected route decisions
- Session queue barrier and retry interceptor
- `AuthBoundNotifier`, `CancellableNotifier`, and `PaginatedListMixin`
- `PaginatedScrollMixin` for scroll-triggered pagination from widget state
- Modular design system where Material 3 is seeded from one color and your real design tokens live in generated theme extensions
- Single-source theme token files for colors and typography plus `samdev theme sync`
- FlutterGen-backed assets and fonts with `samdev assets sync`
- Shared UI primitives like `AppButton`, `AppTextField`, `AppBottomSheet`, `AppNotification`, and `UnfocusWrapper`
- One protected sample feature: `dashboard`
- One paginated and cancellable sample feature: `activity_feed`
  - The sample screen shows the scroll-controller pagination pattern: the
    widget triggers `loadMore()` near the bottom and the notifier merges pages.
- One scaffold-generated feature example: `notes_board`
- Canonical AI docs in `.docs/ai/`
- Generated editor guidance for Antigravity, Copilot, Cursor, and Codex-style agents
- Feature scaffolds own the shared repo. Page scaffolds can be notifier-free,
  and when they do wire a notifier they reuse the shared repo if it already
  exists or stay standalone and repo-free until you bootstrap one later.

## Commands

```bash
samdev create app --name my_new_app --display-name "My New App" --org co.myorg
flutter pub get
dart run lean_builder build
flutter analyze
flutter test
samdev scaffold page --feature settings --name preferences
samdev ai migrate
samdev ai sync
samdev theme sync
samdev assets sync
samdev doctor
```

## Docs

- [Architecture index](docs/architecture/index.md)
- [Setup guide](docs/architecture/setup.md)
- [Feature guide](docs/architecture/feature-guide.md)
- [Template guide](docs/architecture/template-guide.md)
- [Design system guide](docs/architecture/design-system.md)
- [Tooling guide](docs/architecture/tooling.md)

## New App Workflow

1. Clone or copy the template into a fresh project folder.
2. Run `samdev create app --name my_new_app --display-name "My New App" --org co.myorg`.
3. Remove the starter example features you do not want to keep.
4. Run `flutter pub get`.
5. Run `samdev theme sync`.
6. Run `samdev assets sync`.
7. Use `samdev scaffold feature` when you need a new feature boundary and
   `samdev scaffold page` when adding screens inside an existing feature so the
   router and codegen stay in sync. Use `--no-with-notifier` when you only need
   the page file, or let the notifier stay standalone until the feature repo is
   bootstrapped later.
8. Run `dart run lean_builder build`.
9. Run `flutter analyze && flutter test`.

The starter features are examples only. You can delete `dashboard`, `activity_feed`, and `notes_board` once your real modules are in place.
