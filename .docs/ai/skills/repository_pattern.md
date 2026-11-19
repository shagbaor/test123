# Repository Pattern

- Define an interface in `repo/<feature>_repo.dart`.
- Implement it in `repo/<feature>_repo_impl.dart`.
- Wrap async work in `guard()` from `BaseRepository`.
- Normalize transport and cancellation failures into `AppException`.

## Multi-Role Repositories

Vorapicks serves three user types (Buyer, Seller, Rider). Repositories must be **centralized and role-aware**, NOT duplicated per role:

- **One repository per feature**, not per role.
- The repository reads the current role (injected or from session) and routes to the correct API endpoint internally.
- The repository interface stays the same regardless of role.
- Role-specific endpoint mapping happens inside the implementation.

```dart
class OrdersRepoImpl implements OrdersRepo {
  final UserRole currentRole;

  @override
  Future<ApiResponse<List<Order>>> getOrders() {
    final endpoint = _endpointForRole[currentRole];
    return apiClient.get(endpoint);
  }

  static const _endpointForRole = {
    UserRole.buyer: '/buyer/orders',
    UserRole.seller: '/seller/orders',
    UserRole.rider: '/rider/deliveries',
  };
}
```

## What A Repo Owns

- One shared repository per feature.
- Remote data fetching.
- Pagination requests.
- Save/update/delete operations that belong to the feature boundary.
- Request normalization, retry handling, and transport mapping.
- Role-aware endpoint routing (internal, not exposed in the interface).

## What A Repo Does Not Own

- Widget state.
- Page-specific scroll behavior.
- Route guards.
- Auth navigation.
- Theme or asset concerns.
- Role selection logic (that belongs in the auth layer).

## Example Contract

```dart
abstract class SettingsRepo {
  Future<ApiResponse<List<SettingItem>>> getItems();
  Future<ApiResponse<List<SettingItem>>> getItemsPage({required int page});
  Future<ApiResponse<void>> refresh();
}
```

## Implementation Rules

- Keep the interface small and explicit.
- Put the real async implementation behind `guard()`.
- Surface domain-friendly failures through `AppException` or `ApiResponse<T>`.
- When a page is scaffolded before the repo exists, keep the notifier standalone and compile-safe until `samdev scaffold repo` is used later.
- When the repo exists, notifiers should talk to it through the shared feature contract rather than creating a new data source.
- Do NOT create `BuyerOrdersRepo`, `SellerOrdersRepo`, `RiderOrdersRepo`. Create one `OrdersRepo` that handles all roles internally.

<!-- samdev migrate start: skills/repository_pattern.md -->
## Samdev template additions

- Source: `templates/ai/skills/repository_pattern.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

- Define an abstract interface in `repo/<feature>_repo.dart`.
- Implement it in `repo/<feature>_repo_impl.dart` with `@LazySingleton(as:)`.
- Mix in `BaseRepository` and wrap every async call in `guard<T>()`.
- Repos always return `Future<ApiResponse<T>>`. Pages never call HTTP.

## ApiResponse — Sealed Result Type

The template uses a sealed `ApiResponse<T>` so every repo method returns a
typed result the notifier can pattern-match:

sealed class ApiResponse<T> {
  const ApiResponse();
  bool get success => this is Success<T>;
  bool get failure => this is Failure<T>;
  T? get data => this is Success<T> ? (this as Success<T>).data : null;
  AppException? get error =>
      this is Failure<T> ? (this as Failure<T>).error : null;

class Success<T> extends ApiResponse<T> {
  const Success(this.data);
  final T data;

class Failure<T> extends ApiResponse<T> {
  const Failure(this.error, {this.stackTrace});
  final AppException error;
  final StackTrace? stackTrace;

Check `result.success` before accessing `result.data!` in notifiers.

## BaseRepository.guard\<T\>()

The `BaseRepository` mixin provides a `guard<T>()` helper that wraps a
callback and converts exceptions into `ApiResponse`:

mixin BaseRepository {
  Future<ApiResponse<T>> guard<T>(Future<T> Function() callback) async {
    try {
      final result = await callback();
      return Success(result);
    } on Exception catch (error, stackTrace) {
      if (error is AppException) {
        return Failure(error, stackTrace: stackTrace);
      if (error is DioException) {
        return Failure(
          _mapDioException(error, stackTrace: stackTrace),
          stackTrace: stackTrace,
        );
      return Failure(
        AppException(error.toString(), sourceError: error, stackTrace: stackTrace),
        stackTrace: stackTrace,
      );

The internal `_mapDioException` translates Dio failures into typed
`AppException` values (see below).

## AppException Taxonomy

enum AppExceptionType { cancel, auth, validation, network, server, unknown }

| Type | Trigger | Behavior |
|---|---|---|
| `cancel` | `DioExceptionType.cancel` | `isSilent = true`, `shouldNotifyUser = false` |
| `auth` | HTTP 401 / 403 | Prompt re-auth |
| `validation` | HTTP 400 / 409 / 422 | Show field-level errors |
| `network` | Connection / timeout | Show connectivity message |
| `server` | HTTP 5xx | Show generic server error |
| `unknown` | Anything else | Generic fallback |

Key properties:
- `isSilent` — true for cancelled requests; suppress user-facing toasts.
- `shouldNotifyUser` — `!isSilent`; use this in notifiers to decide whether
  to show an error message.

## Abstract Interface + @LazySingleton

// repo/settings_repo.dart
  Future<ApiResponse<void>> updateItem(SettingItem item);

// repo/settings_repo_impl.dart
@LazySingleton(as: SettingsRepo)
class SettingsRepoImpl with BaseRepository implements SettingsRepo {
  SettingsRepoImpl(this._api);
  final ApiClient _api;

  Future<ApiResponse<List<SettingItem>>> getItems() =>
      guard(() => _api.get('/settings').then((r) => r.toSettingItems()));

Register in the injectable module so notifiers receive the interface via
`locator<SettingsRepo>()`.

## Notifier Consumption

Future<void> load() async {
  state = state.copyWith(isLoading: true);
  final result = await _repo.getItems();
  if (!mounted) return;
  if (result.success) {
    state = state.copyWith(items: result.data!, isLoading: false);
  } else {
    state = state.copyWith(error: result.error, isLoading: false);

Always check `result.success` before accessing `result.data!`. A `Failure`
returns `null` for `data`.

## RetryInterceptor

For transient failures (network timeouts, 5xx), the template ships a
`RetryInterceptor` at `core/services/api/retry_interceptor.dart` that applies
exponential backoff. The `ApiClient` registers it automatically. No repo-level
configuration is needed — just use `guard()` and let the interceptor handle
retries for eligible status codes and exception types.

## Standalone Notifier Fallback

When a page is scaffolded before the shared repo exists, keep the notifier
standalone and compile-safe. It can call a local mock or return empty state.
Once `samdev scaffold repo` creates the shared repo, switch the notifier to
accept the repo via constructor injection and remove the local fallback.

<!-- samdev migrate end: skills/repository_pattern.md -->
