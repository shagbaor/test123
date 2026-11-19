# State Management Riverpod

- Providers should be declared as top-level `final` variables.
- Use `AuthBoundNotifier` to react to auth changes safely and to rehydrate or
  reset state when the user logs in or out.
- Keep transient UI-only state out of repositories.
- Prefer explicit state classes over loose maps or ad-hoc mutable fields.

## Multi-Role State Management

Vorapicks serves three user types (Buyer, Seller, Rider). Notifiers must be role-aware:

- Use `currentRoleProvider` inside notifiers to determine the active role.
- One notifier per feature, NOT one per role. Switch behavior internally based on role.
- When the user switches roles, all `autoDispose` providers are invalidated automatically.
- `AuthBoundNotifier` should rehydrate state when role changes, not just on login/logout.

```dart
class DashboardNotifier extends AuthBoundNotifier {
  @override
  void onAuthChanged() {
    super.onAuthChanged();
    // Role change also triggers rehydration
    refresh();
  }

  @override
  Future<void> load() async {
    final role = ref.read(currentRoleProvider);
    switch (role) {
      case UserRole.buyer: return _loadBuyerData();
      case UserRole.seller: return _loadSellerData();
      case UserRole.rider: return _loadRiderData();
    }
  }
}
```

## Notifier Types

- Use `AuthBoundNotifier` for guarded screens or anything that must reset on logout or role switch.
- Use a plain notifier when the screen is public, ephemeral, or clearly not tied to session state.
- Use a paginated notifier when the page loads data in chunks and merges more pages into the same state object.

## State Shape

- Keep state immutable.
- Expose a `refresh()` method when the UI needs a stable refresh action.
- Prefer `copyWith`-style updates over mutating individual fields.
- Model loading, error, and success states explicitly so the UI can render them without guessing.

## Auth Behavior

- Guarded pages should default to auth-bound notifiers.
- When auth changes, the notifier should reset or rehydrate itself instead of leaving stale state on screen.
- When role changes, the notifier must reload data for the new role to prevent stale data leakage.
- Do not rely on repositories to clear UI state when the session changes.

## Role-Aware Providers

- `currentRoleProvider` - Returns the active role. Watch this in UI and notifiers.
- `availableRolesProvider` - Returns all roles the current user can access.
- `appAuthStateProvider` - Carries `selectedRole` and `availableRoles` alongside auth status.

## Example Usage

- `samdev scaffold page --feature settings --name privacy --with-notifier --guarded` should generate an auth-bound notifier by default.
- `samdev scaffold page --feature feed --name browse --with-notifier --paginated` should generate paginated state plus scroll loading.
- For role-exclusive pages, the notifier should still be centralized but check `currentRoleProvider` for role-specific behavior.

<!-- samdev migrate start: skills/state_management_riverpod.md -->
## Samdev template additions

- Source: `templates/ai/skills/state_management_riverpod.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

- Use `AuthBoundNotifier` for guarded screens or anything that must reset on
  logout.
- Use a plain `StateNotifier` when the screen is public, ephemeral, or clearly
  not tied to session state.
- Use a paginated notifier when the page loads data in chunks and merges more
  pages into the same state object.
- Use `StateProvider` for simple singleton app state (e.g.
  `appAuthStateProvider`) — lighter than a full `StateNotifier` when you only
  hold one value.

## Provider Declarations

### Standard page notifier

final settingsProvider =
    StateNotifierProvider.autoDispose<SettingsNotifier, SettingsState>(
  (ref) => SettingsNotifier(locator<SettingsRepo>()),
);

### Detail view keyed by id

final itemProvider =
    StateNotifierProvider.autoDispose.family<ItemNotifier, ItemState, String>(
  (ref, id) => ItemNotifier(locator<Repo>(), id),
);

Use `.family` whenever the notifier needs an identifier to load its data.
The UI calls `ref.watch(itemProvider(itemId))`.

### Singleton app state

final appAuthStateProvider =
    StateProvider.autoDispose<AppAuthState>(
  (ref) => AppAuthState.unauthenticated(),
);

Use `StateProvider` when the state is a single value with no complex logic.
Read it with `ref.watch(appAuthStateProvider)` and mutate with
`ref.read(appAuthStateProvider.notifier).state = ...`.

## Sentinel Pattern for copyWith with Nullable Clearing

When a state field is nullable and you need `copyWith()` to preserve the
existing value while `copyWith(field: null)` clears it, use a sentinel:

const _sentinel = Object();

@immutable
class ItemState {
  const ItemState({this.title, this.error});
  final String? title;
  final String? error;

  ItemState copyWith({Object? title = _sentinel, Object? error = _sentinel}) {
    return ItemState(
      title: identical(title, _sentinel) ? this.title : title as String?,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );

- `state.copyWith()` preserves both fields.
- `state.copyWith(error: null)` clears the error field.

## ref.listen for Side Effects

Use `ref.listen` inside provider factories or `build()` to react to state
changes for navigation, snackbar notifications, or dialog triggers — things
that are side effects, not UI rebuilds:

ref.listen<AppAuthState>(appAuthStateProvider, (prev, next) {
  if (prev != next && next == AppAuthState.unauthenticated) {
    ref.read(routerProvider).replaceAll([const LoginRoute()]);
});

Prefer `ref.listen` over `ref.watch` for one-shot reactions. Use `ref.watch`
when the build output depends on the value.

## ref.watch in Provider Factory

An alternative to `AuthBoundNotifier` for simple cases — watch auth state
directly inside a provider factory so the provider rebuilds on login/logout:

final profileProvider =
    StateNotifierProvider.autoDispose<ProfileNotifier, ProfileState>((ref) {
  final auth = ref.watch(appAuthStateProvider);
  if (!auth.isAuthenticated) return ProfileNotifier.empty();
  return ProfileNotifier(locator<ProfileRepo>(), auth.userId);
});

This resets the notifier whenever auth state changes without needing the
`AuthBoundNotifier` base class.

- Model loading, error, and success states explicitly so the UI can render them
  without guessing.

## mounted Guard in Async Notifiers

After any `await` in a `StateNotifier` or `AsyncNotifier` method, check
`mounted` before updating state:

  state = state.copyWith(isLoading: true);
  final result = await _repo.getItems();
  if (!mounted) return;          // widget disposed while we waited
  state = state.copyWith(items: result.data ?? [], isLoading: false);

This prevents "setState called after dispose" errors.

- When auth changes, the notifier should reset or rehydrate itself instead of
  leaving stale state on screen.

## CancellableNotifier

Extend `CancellableNotifier` when a notifier runs long-lived async work
(polled subscriptions, streaming fetches) that must be cancelled on dispose.
The base class manages `CancelToken` lifecycles automatically.

- `samdev scaffold page --feature settings --name privacy --with-notifier --guarded`
  should generate an auth-bound notifier by default.
- `samdev scaffold page --feature feed --name browse --with-notifier --paginated`
  should generate paginated state plus scroll loading.

<!-- samdev migrate end: skills/state_management_riverpod.md -->
