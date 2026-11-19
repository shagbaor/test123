# AGENTS

This repository is a strongly opinionated Flutter starter template.

Canonical AI source: `.docs/ai/`

# Samdev AI Rules

## Multi-Role Architecture (CRITICAL)

This app serves **three user types** (Buyer, Seller, Rider) in a **single centralized codebase**.
- Never create per-role feature folders, routers, or duplicate screens.
- Use `UserRole` enum, `currentRoleProvider`, `RoleGuard`, and `AppFlowResolver` for all role-aware logic.
- Read the full canonical skill at `.docs/ai/skills/multi_role_architecture.md` before touching any feature.
- Role logic stays at boundaries: routing, API endpoints, dashboard content, and UI rendering.
- One token per session. Role travels in request headers/queries, not in auth tokens.
- Always invalidate state on role switch to prevent stale data leakage.

## Core Architecture

- Keep the app split into `app`, `core`, and `features`.
- Repositories own data access and return `ApiResponse<T>`.
- Notifiers own feature state and orchestration.
- Route gating must use the shared app flow resolver instead of duplicating auth navigation logic.
- Session-aware network behavior must go through the session manager and barrier interceptor.

## State Management

- Use `StateNotifierProvider` for feature state.
- Use `StateNotifierProvider.autoDispose` when a generated notifier should be
  released automatically after the screen stops watching it.
- Use `AuthBoundNotifier` for auth-aware keep-alive state that should react to login/logout.
- When generating or requesting CLI commands, pass every promptable argument and
  modifier explicitly so `samdev` does not need to ask follow-up questions.
- For scaffold commands, prefer full flag sets in AI-driven runs, including the
  negative forms like `--no-with-notifier` when the answer is intentionally no.
- `samdev scaffold feature` and `samdev scaffold page` can accept `--preset`,
  repeatable `--param`, `--model`, and `--child-of` to reduce the amount of
  manual rewriting needed after generation.
- Treat auth-bound notifiers as the default behavior for guarded pages. Only opt out when a screen is intentionally public or when you explicitly need a public notifier.
- For page scaffolds, let auth-bound follow the guarded route state by default.
- A page scaffold can be notifier-free when the screen is purely visual.
- When page or notifier scaffolding does not find a feature repo yet, keep the generated notifier standalone and compile-safe instead of inventing a repo.
- Use `CancellableNotifier` when requests can be superseded or abandoned.
- Use `PaginatedListMixin` for endless lists and page loading.
- Use `PaginatedScrollMixin` in widget state when a screen should trigger the
  next page automatically from scroll position.
- Keep pagination scroll-driven when the UX calls for endless loading:
  attach the mixin controller to the list, trigger `loadMore()` near the bottom,
  and let the notifier handle merge/reset logic.
- Prefer a loading footer or inline spinner for automatic pagination instead of
  a separate "load more" button unless the design explicitly needs one.
- Prefer top-level provider declarations and explicit state classes over loose mutable fields.

## Safety Rules

### AI Concurrency & Lock Discipline
- **NEVER MANUALLY EDIT `.ai_locks/` FILES.** You must only acquire and release locks using the `samdev ai lock` CLI commands.
- Before starting any new feature or fix, you MUST check for active locks using `samdev ai lock status`.
- If your target domain is logically locked by another AI platform, you MUST refuse to override it and inform the user of the active lock.
- Before making file changes to a new feature, you must acquire a lock using `samdev ai lock acquire --task <feature_name> --platform <your_platform_name>`.
- When your task is definitively completed and the user confirms, you MUST run `samdev ai lock release --task <feature_name>`.

- Never hardcode provider-specific instruction drift in multiple places.

## Code Generation

- Use `dart run lean_builder build`.
- Use `samdev theme sync` after editing theme color or typography token definitions.
- Use `samdev assets sync` after adding, renaming, or declaring assets that FlutterGen should expose.
- Do not introduce `build_runner watch`.
- Prefer generated `auto_route` and `injectable` outputs over manual rewiring.

## Scaffolding

- Prefer `samdev create app` for new app bootstrapping.
- Prefer `samdev scaffold feature`, `samdev scaffold page`, `samdev scaffold repo`,
  `samdev scaffold notifier`, and `samdev scaffold widget` for repeated Flutter boilerplate.

### EXTREME AGGRESSIVE RULE: ZERO-PROMPTS REQUIRED
- **AI AGENTS MUST NEVER TRIGGER INTERACTIVE PROMPTS.** You must explicitly provide **every** applicable parameter and modifier boolean pair for the scaffold commands up front.
- If you don't provide the explicit answer, the CLI halts and asks a human. This is UNACCEPTABLE.
- Pass boolean flags explicitly by choosing the correct affirmative or negative form. Examples:
  - `--with-notifier` OR `--no-with-notifier`
  - `--stateful` OR `--no-stateful`
  - `--paginated` OR `--no-paginated`
  - `--authenticated` OR `--no-authenticated`
  - `--guarded` OR `--no-guarded`
  - `--auto-dispose` OR `--no-auto-dispose`
  - `--route` OR `--no-route`
- Always pass `--force` unless checking for failure explicitly.
- Use layout modifiers (`--preset`, `--model`, `--child-of`, and `--param "field:Type"`) aggressively to structure the screen up front instead of manually doing rewrites later.

- Use `samdev scaffold feature` when you need a new feature boundary; it is the
  only command that creates the shared feature repository and implementation.
- When using `samdev scaffold page`, let the tool wire the router, run codegen,
  and you MUST pass explicit flags instead of relying on the prompts (`--with-notifier`, `--paginated`, `--authenticated`, `--guarded`, `--auto-dispose`, `--route`).
- `samdev scaffold widget` can create a shared widget or a feature-local widget
  depending on whether `--shared` or `--feature` is supplied.
- When `samdev scaffold page` wires a notifier, auth-bound should follow the
  guarded route state by default unless you explicitly override it.
- A page scaffold does not create a repository for you. If the feature repo
  already exists, the generated notifier can point at it; otherwise the
  notifier stays standalone and repo-free.
- When `samdev scaffold page` wires a notifier and the shared feature repo
  exists, it should point at that repo, not a page-local repo.
- Use `samdev scaffold notifier` for page-level notifier/state boilerplate.
  Generated notifier modules expose `refresh()` by default so page buttons can
  call a stable API.
- Pass `--auto-dispose` when the generated notifier should clean itself up once
  no UI is watching it.
- If a page or notifier scaffold runs before the shared repo exists, keep the
  notifier standalone and compile-safe instead of creating a repo automatically.
- Prefer `samdev ai skill add` when adding a new canonical AI skill file.
- Prefer `samdev ai skill add` and `samdev ai migrate` when creating or
  updating AI guidance so the canonical `.docs/ai/` stays in sync with the
  template and provider outputs.
- When AI needs to author a new skill or rule, it should update the canonical
  `.docs/ai/` through the Samdev workflow instead of writing provider-specific
  files by hand.
- Use `samdev ai migrate` to upgrade older projects to the current tooling
  guidance and scaffold workflow.
- `samdev ai migrate` should walk every markdown file under `templates/ai/`,
  diff those files against the target project's `.docs/ai/`, and merge only the
  missing guidance without deleting existing project notes.
- New template AI skills and rules must be picked up automatically by migrate;
  do not hardcode per-skill migration handlers.
- Keep generated files in the standard feature layout.
- Add routes through the router markers so the generator can keep working.
- Use `samdev doctor` as the read-only drift checker before handing work to
  another provider. It should catch missing router markers, stale generated
  route files, import drift, manifest version drift, and AI sync mismatches
  without trying to fix them yet.
- Treat starter sample features as disposable examples, not required modules in downstream apps.
- Use FlutterGen accessors from `lib/gen/` for images, SVGs, and fonts instead of raw asset strings when available.

## Flutter Workflow Hygiene

- **Strict Class Limits**: Every presentation layout or page file must contain exactly one public widget class. Never define private helper widget classes (prefixed with `_`) at the bottom of files.
- **Inline Small Layouts**: Write simple, single-use visual configurations (headers, search inputs, empty states, loader spinners, presentational detail blocks) directly inline in the main `build()` method using standard primitives.
- **Extract to Separate Files**: Move complex, stateful, or scrolling layout sections (e.g. lists, grids, custom timers) into their own public files under `widgets/` with exactly one class per file.
- **Direct Riverpod Access**: Extracted sub-widgets under `widgets/` must watch Riverpod provider state directly (using `ConsumerWidget` or `ConsumerStatefulWidget`) instead of receiving data and dispatch callbacks passed down from parents.
- **Shared App Primitives**: Never use raw Material/Flutter widgets (like `TextButton` or `TextField`) when custom project-defined wrappers (like `AppButton`, `AppTextField`, `AppBottomSheet`, `UnfocusWrapper`, `Gap`) exist.
- Use the feature folder for feature-only widgets and `lib/core/widget` for shared widgets that belong to the app as a whole.
- Do not over-extract tiny presentational primitives so aggressively that the page layout becomes fragmented or hard to follow. Refer to the canonical skill at `.docs/ai/skills/widget_composition_and_extraction.md` for specific line counts and complexity thresholds.

## UI and Design System

- Prefer shared app primitives before raw Material widgets when equivalents exist.
- Use `context` extensions for colors, typography, and modal helpers instead of repeating `Theme.of(...)` lookups in feature code.
- Prefer `Gap` for spacing. Reserve `SizedBox` for explicit sizing constraints, wrappers, and layout bounds.
- Keep feature styling on the design system rails: shared widgets, theme tokens, and context extensions first; ad hoc colors and text styles second.
- Keep Material 3 generic and seed-driven. Put product-specific color and typography language in your own generated theme extensions.
- Keep theme tokens semantic. Prefer your actual design-language names like `uberRed`, `onionsPurple`, `inkMid`, `h1`, or `body` over screen-specific naming or direct Material slot names.
- Edit theme definitions in the single-source token files, then regenerate the derived theme files instead of hand-editing multiple outputs.
- Update `lib/core/theme/color_tokens.dart` and `lib/core/theme/typography_tokens.dart`, then run `samdev theme sync` so the generated context extensions stay in sync.
- Use responsive sizing helpers intentionally for screen-relative spacing and measurements.
- Use `samdev assets sync` as the normal path for new branded assets and generated accessors.

## Feedback and Interaction

- Prefer app-owned notifications over raw `ScaffoldMessenger` snack bars.
- Prefer the shared bottom-sheet helper and shared bottom-sheet shell over direct `showModalBottomSheet` calls.
- Prefer lightweight reusable primitives for repeated UX behavior like dismissing focus, responsive scrolling, and shared sheets.

## Template Warning

- This app was generated by `samdev` for `vorapicks`.
- New AI rules and skills must be added directly to `.docs/ai/`.
- Do not create parallel rule sets in provider folders.
- Use `samdev ai sync` to project `.docs/ai/` into provider-specific outputs.
- The CLI is the only approved sync path.

<!-- samdev migrate start: rules.md -->
## Samdev template additions

- Source: `templates/ai/rules.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

These are the non-negotiable invariants. Skills hold the depth — load them
on demand using the map below. When this file and a skill disagree, this file
wins.

## Non-Negotiable Invariants

### 1. Dependency Injection — Notifiers via `ref`, never via constructors

- Obtain a notifier inside `build()` with `ref.read(provider.notifier)`.
- Observe state with `ref.watch(provider)` or `ref.watch(provider.select(...))`.
- **NEVER pass a notifier, state, or `ref` through a widget constructor.**
  Widgets that need state are `ConsumerWidget` / `ConsumerStatefulWidget`
  and read the provider directly.
- Providers are top-level `final` declarations. State classes are immutable
  with `copyWith`.

### 2. Widget Decomposition — named widgets, no private helpers

- **NEVER write private helper methods that return widgets** (no `_buildHeader()`,
  `_buildList()`). Extract into named widget classes instead.
- **One public widget class per file.** No private `_Foo` classes at the
  bottom of a page file.
- Inline a block when it is under ~80 lines and simple. Extract to a separate
  file when it exceeds ~80-100 lines, owns complex sub-trees (GridView.builder,
  complex forms), holds stateful controllers (scroll/animation/text editing),
  or requires custom async loops.
- **Extracted widgets watch providers directly.** Sub-widgets extend
  `ConsumerWidget` / `ConsumerStatefulWidget` and call
  `ref.read(provider.notifier).method()` themselves. Do NOT pass notifiers,
  state, or callbacks down through constructors — pass only entity ids.
- Start local in the feature's `presentation/widgets/`; promote to
  `lib/core/widget` only when a widget is shared across features.
- Do not over-extract tiny primitives that fragment the screen.

### 3. Feature Layout — one boundary, one shared repo

- `lib/features/<feature>/` owns `models/`, `presentation/` (pages,
  providers, widgets), and `repo/`.
- One shared repository per feature, created by `samdev scaffold feature` or
  `samdev scaffold repo`. Page-local notifiers point at the shared repo when
  it exists and stay standalone when it does not.
- Shared widgets live in `lib/core/widget`. Feature-only widgets stay in the
  feature folder.

### 4. State Management — the right notifier for the job

- `StateNotifierProvider` for feature state.
- `StateNotifierProvider.autoDispose` when the notifier should release once
  no UI watches it.
- `AuthBoundNotifier` for auth-aware keep-alive state on guarded pages
  (default for guarded routes; opt out only for intentionally public screens).
- `CancellableNotifier` when requests can be superseded.
- `PaginatedScrollMixin` in widget state for scroll-driven endless lists;
  `PaginatedListMixin` in the notifier for merge/reset logic.

### 5. Data and Network — through the shared seams

- Repositories return `ApiResponse<T>`. Pages never call HTTP or storage
  directly.
- Session-aware network behavior goes through the session manager and
  barrier interceptor. Route gating uses the shared app flow resolver —
  never duplicate auth-navigation logic per page.

### 6. Layout Choice — use Column for static content, ListView.builder for dynamic lists

- **Default to `Column` for static layouts** with a fixed, small number of
  children. Do not use `ListView` as a blind replacement for `Column`.
- **Use `ListView.builder` for dynamic/large lists** where items come from a
  data source and item count varies. The `builder` constructor is lazy —
  it builds only visible items.
- **Use `ListView` (non-builder) only when you need scrollability AND have
  a small, known set of children** AND passing them to the `children:`
  parameter reads better than `Column` inside `SingleChildScrollView`.
- **Never wrap a `Column` inside `ListView`**. If you need both scrollability
  and a static child set, use `SingleChildScrollView` + `Column`.

### 7. Only LeanBuilder — never ViewBuilder or any other codegen tool

- **Only `lean_builder`** is used for code generation (injectable, routes).
- **Never mention, reference, or hallucinate "ViewBuilder"** or any other
  codegen tool. If a tool name is in doubt, use `lean_builder`. The CLI
  runs `dart run lean_builder build` after scaffold operations.
- This project does not use `ViewBuilder`, `AutoRouter`'s built-in builder,
  or any alternative codegen system.

### 8. Scaffolding — never manual, always via samdev

- **NEVER create feature/page/repo/notifier/widget files manually** by
  writing Dart source to `lib/features/` by hand. ALWAYS use the samdev
  scaffold commands or the `samdev_scaffold_*` MCP tools.
- `samdev scaffold feature --name <name>` creates the feature boundary +
  shared repo + route. Do not `mkdir` feature folders yourself.
- `samdev scaffold page --feature <f> --name <n>` creates a page + route
  wiring. Do not write page files yourself.
- `samdev scaffold notifier`, `samdev scaffold repo`, `samdev scaffold widget`
  — same rule. The scaffold tools wire routes, register providers, and
  generate correct boilerplate. Manual creation skips all of that.
- If an MCP server is connected, prefer the `samdev_scaffold_*` tools over
  bash commands — they return structured results and the agent sees the
  full parameter schema.
- After scaffolding, run `samdev ai sync` to refresh provider outputs.

### 8. No AppBar — pages handle their own app bar

- **Never generate `AppBar` in scaffolded pages.** Scaffolds produce bare
  pages with no `appBar:` property. The project uses a custom app bar
  approach — each app defines its own header/navigation component.
- The `AppBarTheme` in the core theme config is infrastructure and stays.
  It is NOT a generated `AppBar` widget — do not remove it.
- If a page needs a header, build it as part of the page's body (a custom
  widget at the top of the `Column`), not via `Scaffold.appBar`.

## Action → Skill Map

Load the matching skill when your task touches its domain. Skills live in
`.docs/ai/skills/` (or `.agents/skills/<name>/SKILL.md`).

| When you are… | Load this skill |
|---|---|
| Creating a feature/page/repo/notifier/widget | `samdev_cli_workflows` (and use `samdev_scaffold_*` MCP tools — never manual) |
| Editing or writing a `*_page.dart` | `widget_composition_and_extraction` |
| Editing or writing a `*_notifier.dart` / provider | `state_management_riverpod` |
| Editing or writing a repository | `repository_pattern` |
| Writing a data model or DTO | `model_pattern` |
| Writing an enum | `enum_pattern` |
| Handling API responses / errors | `api_response_handling` |
| Wiring dependencies / `@LazySingleton` / `locator` | `dependency_injection` |
| Configuring flavors / `--dart-define` / env | `environment_flavor_config` |
| Building a multi-role app (buyer/seller/rider…) | `multi_role_architecture` |
| Adding or changing a route / app flow | `routing_and_app_flow` |
| Working on auth, session, or token refresh | `auth_state_routing`, `session_gating_and_refresh` |
| Building a paginated or endless list | `pagination_and_scroll_loading` |
| Adding empty states, shimmer, or skeleton loaders | `empty_states_and_skeleton_loaders` |
| Using modals, snack bars, or page shells | `feedback_modals_and_shells` |
| Styling, theming, or using design tokens | `theming_system` |
| Adding assets or FlutterGen accessors | `assets_and_fluttergen` |
| Running codegen or build_runner | `codegen_and_tooling` |
| Deciding where a widget belongs | `shared_widget_boundary` |
| Structuring a feature folder | `feature_module_structure` |
| Storing tokens/secrets or user preferences | `secure_storage_abstraction` |
| Adding client-side filtering/grouping to state | `state_class_query_patterns` |
| Implementing debounced text search | `debounced_search` |
| Adding deep linking / deferred links | `deep_linking` |
| Adding push or local notifications | `push_notifications` |
| Writing string/date/number extensions | `string_date_utilities` |
| Running `samdev` CLI commands | `samdev_cli_workflows` |

- **NEVER MANUALLY EDIT `.ai_locks/` FILES.** Only `samdev ai lock` commands
  may touch them.
- Before starting any new feature or fix, check `samdev ai lock status`.
- If your target domain is locked by another platform, refuse to override
  it and report the active lock to the user.
- Before file changes to a new feature, acquire a lock:
  `samdev ai lock acquire --task <feature> --platform <platform>`.
- When the task is done and the user confirms, release it:
  `samdev ai lock release --task <feature>`.

### Zero-Prompts Rule
- **AI AGENTS MUST NEVER TRIGGER INTERACTIVE PROMPTS.** Pass every promptable
  argument and every boolean modifier pair explicitly up front.
- Use the affirmative or negative form deliberately: `--with-notifier` /
  `--no-with-notifier`, `--stateful` / `--no-stateful`, `--paginated` /
  `--no-paginated`, `--authenticated` / `--no-authenticated`, `--guarded` /
  `--no-guarded`, `--auto-dispose` / `--no-auto-dispose`, `--route` /
  `--no-route`.
- Always pass `--force` unless you are deliberately testing failure.
- Use layout modifiers (`--preset`, `--model`, `--child-of`,
  `--param "field:Type"`) to structure the screen up front instead of
  rewriting later. Full flag reference lives in the `samdev_cli_workflows`
  skill.

## Sync Discipline

- `.docs/ai/` is the canonical source. Edit it there, then run
  `samdev ai sync` to regenerate provider outputs.
- Never hand-edit `.agents/`, `.cursor/`, `.github/copilot-instructions.md`,
  or `AGENTS.md` — they are generated.
- Add new skills via `samdev ai skill add`, then `samdev ai sync`.
- Upgrade older projects with `samdev ai migrate`.
- Run `samdev doctor` as the read-only drift checker before handing work to
  another provider.

<!-- samdev migrate end: rules.md -->

## Skill Index

Skills are loadable files, not inlined here. Open the one that matches your task:

- **api_response_handling** — API Response Handling
  `.docs/ai/skills/api_response_handling.md`
- **assets_and_fluttergen** — Assets and FlutterGen
  `.docs/ai/skills/assets_and_fluttergen.md`
- **auth_state_routing** — Auth State Routing & Flow Resolution
  `.docs/ai/skills/auth_state_routing.md`
- **codegen_and_tooling** — Codegen and Tooling
  `.docs/ai/skills/codegen_and_tooling.md`
- **debounced_search** — Debounced Search
  `.docs/ai/skills/debounced_search.md`
- **deep_linking** — Deep Linking
  `.docs/ai/skills/deep_linking.md`
- **dependency_injection** — Dependency Injection
  `.docs/ai/skills/dependency_injection.md`
- **design_system_and_ui_primitives** — Design System and UI Primitives
  `.docs/ai/skills/design_system_and_ui_primitives.md`
- **device_telemetry_and_auditing** — Device Telemetry & Session Auditing
  `.docs/ai/skills/device_telemetry_and_auditing.md`
- **empty_states_and_skeleton_loaders** — Empty States & Skeleton Loaders
  `.docs/ai/skills/empty_states_and_skeleton_loaders.md`
- **enum_pattern** — Enum Pattern
  `.docs/ai/skills/enum_pattern.md`
- **environment_flavor_config** — Environment and Flavor Config
  `.docs/ai/skills/environment_flavor_config.md`
- **feature_module_structure** — Feature Module Structure
  `.docs/ai/skills/feature_module_structure.md`
- **feedback_modals_and_shells** — Feedback, Modals, and Page Shells
  `.docs/ai/skills/feedback_modals_and_shells.md`
- **file_creation_guard** — File Creation Guard
  `.docs/ai/skills/file_creation_guard.md`
- **model_pattern** — Data Model Pattern
  `.docs/ai/skills/model_pattern.md`
- **multi_role_architecture** — Multi-Role Architecture (Buyer, Seller, Rider)
  `.docs/ai/skills/multi_role_architecture.md`
- **pagination_and_scroll_loading** — Pagination and Scroll Loading
  `.docs/ai/skills/pagination_and_scroll_loading.md`
- **push_notifications** — Push Notifications
  `.docs/ai/skills/push_notifications.md`
- **repository_pattern** — Repository Pattern
  `.docs/ai/skills/repository_pattern.md`
- **routing_and_app_flow** — Routing and App Flow
  `.docs/ai/skills/routing_and_app_flow.md`
- **samdev_cli_workflows** — Samdev CLI Workflows
  `.docs/ai/skills/samdev_cli_workflows.md`
- **secure_storage_abstraction** — Secure Storage Abstraction
  `.docs/ai/skills/secure_storage_abstraction.md`
- **session_gating_and_refresh** — Advanced Session Gating & Token Refresh
  `.docs/ai/skills/session_gating_and_refresh.md`
- **shared_widget_boundary** — Shared Widget Boundary
  `.docs/ai/skills/shared_widget_boundary.md`
- **spacing_responsive_layout** — Spacing and Responsive Layout
  `.docs/ai/skills/spacing_responsive_layout.md`
- **state_class_query_patterns** — State Class Query Patterns
  `.docs/ai/skills/state_class_query_patterns.md`
- **state_management_riverpod** — State Management Riverpod
  `.docs/ai/skills/state_management_riverpod.md`
- **string_date_utilities** — String, Date, and Number Extensions
  `.docs/ai/skills/string_date_utilities.md`
- **theme_context_and_styling** — Theme, Context, and Styling
  `.docs/ai/skills/theme_context_and_styling.md`
- **theming_system** — Theming System
  `.docs/ai/skills/theming_system.md`
- **widget_composition_and_extraction** — Widget Composition and Extraction
  `.docs/ai/skills/widget_composition_and_extraction.md`

