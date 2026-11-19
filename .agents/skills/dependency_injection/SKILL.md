# Dependency Injection

- Use GetIt + Injectable for all service registration.
- Never call `GetIt.instance` directly — use the `locator` alias from `injection.dart`.
- Register abstractions with `@LazySingleton(as: Interface)` on the implementation.
- Use `@module` classes for third-party types you cannot annotate directly.
- Run `dart run lean_builder build` after changing any `@injectable` or `@module` annotation.

## Registration Patterns

### Singleton (default lifetime)

Use `@lazySingleton` for services that should live for the app lifetime:

```dart
@LazySingleton(as: SessionManager)
class SessionManagerImpl implements SessionManager {
  SessionManagerImpl(this._dio);
  final Dio _dio;
}
```

### Transient (new instance each time)

Use `@injectable` when every consumer needs a fresh instance:

```dart
@injectable
class PaginationCursor {
  PaginationCursor();
  int _page = 1;
}
```

### Third-Party Module

Use `@module` on an abstract class inside `injection.dart` for types whose source you do not control:

```dart
@module
abstract class RegisterModule {
  @lazySingleton
  AppConfig appConfig() => AppConfig.fromEnvironment();

  @lazySingleton
  Dio dio(AppConfig config, SessionManager sessionManager) {
    final dio = Dio(BaseOptions(baseUrl: config.baseUrl));
    dio.interceptors.add(SessionBarrierInterceptor(sessionManager, dio));
    return dio;
  }
}
```

Injectable resolves constructor parameters automatically — `dio(AppConfig, SessionManager)` receives the already-registered singletons.

## Resolution Rules

### In providers and notifiers

Use `locator<T>()` when you need to resolve a dependency imperatively:

```dart
final repo = locator<ActivityFeedRepo>();
```

Prefer constructor injection inside the notifier itself so the dependency is explicit and testable:

```dart
@injectable
class ActivityFeedNotifier extends _$ActivityFeedNotifier {
  ActivityFeedNotifier(this._repo);
  final ActivityFeedRepo _repo;
}
```

### In services and repos

Always receive dependencies through the constructor. Never reach into the locator from inside a service or repository implementation.

## Codegen

- Generated output lands in `injection.config.dart` (part of `injection.dart`).
- Rebuild after any registration change: `dart run lean_builder build`.
- The generated `init()` extension wires all `@injectable` and `@module` registrations into `locator`.

## Anti-Patterns

- Do not register the same type twice with different scopes.
- Do not use `locator<T>()` inside repo or service constructors — inject explicitly.
- Do not forget `@lazySingleton` on singletons; without it Injectable treats them as transient.
- Do not import `injection.config.dart` from anywhere except `injection.dart`.
