# API Response Handling

- Every repository method returns `Future<ApiResponse<T>>`.
- Never call HTTP/Dio directly from a page or notifier — go through the repo.
- Never access `result.data!` without checking `result.success` first.
- Treat cancellations as silent; treat auth/validation/network errors as user-visible.

## Sealed Class Hierarchy

`ApiResponse<T>` is a sealed class with two subtypes. Check `result.success`
before unwrapping; switch on the sealed type when branch logic differs:

```dart
sealed class ApiResponse<T> {
  const ApiResponse();
  bool get success => this is Success<T>;
  bool get failure => this is Failure<T>;
  T? get data => this is Success<T> ? (this as Success<T>).data : null;
  AppException? get error =>
      this is Failure<T> ? (this as Failure<T>).error : null;
}

class Success<T> extends ApiResponse<T> {
  const Success(this.data);
  @override
  final T data;
}

class Failure<T> extends ApiResponse<T> {
  const Failure(this.error, {this.stackTrace});
  @override
  final AppException error;
  final StackTrace? stackTrace;
}
```

## The `guard()` Mixin

`BaseRepository` is a mixin that wraps any async call in try/catch and maps
transport errors to typed `AppException` values:

```dart
mixin BaseRepository {
  Future<ApiResponse<T>> guard<T>(Future<T> Function() callback) async {
    try {
      return Success(await callback());
    } on Exception catch (error, stackTrace) {
      if (error is AppException) return Failure(error, stackTrace: stackTrace);
      if (error is DioException) {
        return Failure(_mapDioException(error, stackTrace: stackTrace),
            stackTrace: stackTrace);
      }
      return Failure(
          AppException(error.toString(), sourceError: error, stackTrace: stackTrace),
          stackTrace: stackTrace);
    }
  }
}
```

Every repo implementation uses it:

```dart
class SettingsRepoImpl with BaseRepository implements SettingsRepo {
  @override
  Future<ApiResponse<List<SettingItem>>> getItems() =>
      guard(() => _api.get('/settings').then((r) => /* parse */));
}
```

## DioException → AppException Mapping

| Condition | Type | Silent |
|---|---|---|
| `DioExceptionType.cancel` | `cancel` | `true` |
| Status 401, 403 | `auth` | `false` |
| Status 400, 409, 422 | `validation` | `false` |
| Connection/timeout errors | `network` | `false` |
| Status ≥ 500 | `server` | `false` |
| Everything else | `unknown` | `false` |

```dart
enum AppExceptionType { cancel, auth, validation, network, server, unknown }

class AppException implements Exception {
  final String message;
  final int? code;
  final AppExceptionType type;
  final bool isSilent;
  bool get shouldNotifyUser => !isSilent;
}
```

## Consuming ApiResponse in Notifiers

```dart
Future<void> loadItems() async {
  state = state.copyWith(isLoading: true, error: null);
  final result = await _repo.getItems();
  if (result.success) {
    state = state.copyWith(items: result.data!, isLoading: false);
  } else {
    state = state.copyWith(isLoading: false, error: result.error!.message);
  }
}
```

For silent failures (cancelled requests that should not flash an error):

```dart
final result = await _repo.getItems();
if (result.isSilentFailure) return;
if (!result.success && result.error!.shouldNotifyUser) {
  // show snackbar
}
```

## Rules

- Repositories **always** return `ApiResponse<T>`. Never throw raw exceptions.
- Pages and notifiers **never** call Dio/HTTP directly.
- Never use `result.data!` without a prior `result.success` check.
- Never catch and swallow exceptions in the notifier — let `guard()` handle it.
