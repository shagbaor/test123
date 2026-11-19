# Environment and Flavor Config

- Use `AppConfig` as the single source of truth for environment-specific values.
- Never hardcode URLs, keys, or secrets in source — pass them via `--dart-define`.
- `AppConfig.fromEnvironment()` reads compile-time constants through `String.fromEnvironment()`.
- Inject `AppConfig` via the `@module` class in `injection.dart` so every service receives it through its constructor.

## AppConfig Shape

```dart
class AppConfig {
  const AppConfig({
    required this.appName,
    required this.organization,
    required this.baseUrl,
    required this.androidApplicationId,
    required this.iosBundleId,
  });

  factory AppConfig.fromEnvironment() {
    return const AppConfig(
      appName: String.fromEnvironment('APP_NAME', defaultValue: 'Samdev App Template'),
      organization: String.fromEnvironment('APP_ORGANIZATION', defaultValue: '__APP_ORGANIZATION__'),
      baseUrl: String.fromEnvironment('APP_BASE_URL', defaultValue: 'https://api.example.com/v1'),
      androidApplicationId: String.fromEnvironment('ANDROID_APPLICATION_ID', defaultValue: '__ANDROID_APPLICATION_ID__'),
      iosBundleId: String.fromEnvironment('IOS_BUNDLE_ID', defaultValue: '__IOS_BUNDLE_ID__'),
    );
  }

  final String appName;
  final String organization;
  final String baseUrl;
  final String androidApplicationId;
  final String iosBundleId;
}
```

## Injecting AppConfig

Registered once in the `@module` class inside `injection.dart`:

```dart
@module
abstract class RegisterModule {
  @lazySingleton
  AppConfig appConfig() => AppConfig.fromEnvironment();
}
```

Any service that needs config values receives `AppConfig` via constructor injection:

```dart
@LazySingleton(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this._dio, this._config);
  final Dio _dio;
  final AppConfig _config;

  @override
  Future<void> login(String email, String password) {
    return _dio.post('${_config.baseUrl}/auth/login', data: { ... });
  }
}
```

## Build Commands

### Development

```bash
flutter run --dart-define=APP_BASE_URL=https://staging.api.example.com/v1 \
            --dart-define=APP_NAME="My App Dev" \
            -t lib/main.dart
```

### Production build

```bash
flutter build apk --dart-define=APP_BASE_URL=https://api.example.com/v1 \
                  --dart-define=APP_NAME="My App" \
                  --dart-define=APP_ORGANIZATION=co.myorg \
                  --dart-define=ANDROID_APPLICATION_ID=co.myorg.myapp \
                  --dart-define=IOS_BUNDLE_ID=co.myorg.myapp \
                  -t lib/main.dart
```

## Per-Flavor Firebase Config

If the app uses Firebase, place flavor-specific config files at the platform level:

- `android/app/src/dev/google-services.json`
- `android/app/src/prod/google-services.json`
- `ios/Runner/GoogleService-Info.plist` (use Xcode target membership per flavor)

Configure `android/app/build.gradle` `flavorDimensions` + `productFlavors` to select the correct `google-services.json` at build time.

## Rules

- Never read environment values outside `AppConfig.fromEnvironment()`.
- Never duplicate `String.fromEnvironment()` calls in service code.
- Treat `AppConfig` as immutable — it is a compile-time snapshot.
- If you need a new environment field, add it to `AppConfig` with a sensible default, then update build scripts.
