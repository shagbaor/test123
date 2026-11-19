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
      appName: String.fromEnvironment(
        'APP_NAME',
        defaultValue: 'Vorapicks',
      ),
      organization: String.fromEnvironment(
        'APP_ORGANIZATION',
        defaultValue: 'co.vorapicks',
      ),
      baseUrl: String.fromEnvironment(
        'APP_BASE_URL',
        defaultValue: 'https://api.example.com/v1',
      ),
      androidApplicationId: String.fromEnvironment(
        'ANDROID_APPLICATION_ID',
        defaultValue: 'co.vorapicks.vorapicks',
      ),
      iosBundleId: String.fromEnvironment(
        'IOS_BUNDLE_ID',
        defaultValue: 'co.vorapicks.vorapicks',
      ),
    );
  }

  final String appName;
  final String organization;
  final String baseUrl;
  final String androidApplicationId;
  final String iosBundleId;
}
