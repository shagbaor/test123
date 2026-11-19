# Secure Storage Abstraction

- Define an abstract `AppStorageService` interface in `core/services/`.
- Implement it with `FlutterSecureStorage` for secrets and `SharedPreferences` for non-sensitive data.
- Inject the abstraction into services via constructor — never call storage plugins directly from features.
- All storage access goes through the abstract interface for testability.

## macOS Fallback

`FlutterSecureStorage` requires Keychain entitlements on macOS. Use `SharedPreferences` as a fallback during local development:

```dart
bool get _useSharedPrefs => Platform.isMacOS;
```

Guard every read/write/delete path with this check so the same interface works on all platforms.

## Abstract Interface

```dart
// core/services/app_storage_service.dart
abstract class AppStorageService {
  Future<void> write({required String key, required String value});
  Future<String?> read({required String key});
  Future<void> delete({required String key});
  Future<void> clear();

  Future<void> setToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();

  Future<void> setRefreshToken(String token);
  Future<String?> getRefreshToken();
  Future<void> deleteRefreshToken();

  Future<void> saveUser(String userJson);
  Future<String?> getUser();
  Future<void> deleteUser();
}
```

## Key Namespacing

Prefix all storage keys with `app+` to avoid collisions. Keep key constants `static const` inside the implementation:

```dart
static const String _tokenKey = 'app+auth_token';
static const String _refreshTokenKey = 'app+refresh_token';
static const String _userKey = 'app+auth_user';
static const String _preferencesKey = 'app+user_preferences';
```

Never scatter raw key strings across the codebase.

## Concrete Implementation

```dart
@LazySingleton(as: AppStorageService)
class AppStorageServiceImpl implements AppStorageService {
  AppStorageServiceImpl()
      : _secureStorage = const FlutterSecureStorage(
          iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
        );

  final FlutterSecureStorage _secureStorage;
  SharedPreferences? _sharedPrefs;

  bool get _useSharedPrefs => Platform.isMacOS;

  Future<void> _ensurePrefs() async {
    if (_useSharedPrefs && _sharedPrefs == null) {
      _sharedPrefs = await SharedPreferences.getInstance();
    }
  }

  @override
  Future<void> write({required String key, required String value}) async {
    if (_useSharedPrefs) {
      await _ensurePrefs();
      await _sharedPrefs!.setString(key, value);
    } else {
      await _secureStorage.write(key: key, value: value);
    }
  }

  @override
  Future<String?> read({required String key}) async {
    if (_useSharedPrefs) { await _ensurePrefs(); return _sharedPrefs!.getString(key); }
    return _secureStorage.read(key: key);
  }

  @override
  Future<void> delete({required String key}) async {
    if (_useSharedPrefs) { await _ensurePrefs(); await _sharedPrefs!.remove(key); }
    else { await _secureStorage.delete(key: key); }
  }
}
```

Typed convenience methods (`setToken`, `getToken`, `saveUser`, etc.) delegate to `write`/`read`/`delete` with the appropriate key constant. For collections, serialize to JSON strings with `jsonEncode`/`jsonDecode`.

## Injection

Register with `@LazySingleton(as: AppStorageService)` and inject via constructor. Features never import `flutter_secure_storage` or `shared_preferences` directly — the service boundary isolates storage from business logic and makes it trivial to mock in tests.

```dart
@LazySingleton()
class AuthRepository {
  AuthRepository(this._storage);
  final AppStorageService _storage;

  Future<void> saveToken(String token) => _storage.setToken(token);
}
```
