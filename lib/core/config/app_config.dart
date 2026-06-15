import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppEnvironment { dev, staging, prod }

class AppConfig {
  const AppConfig({required this.environment, required this.apiBaseUrl});

  final AppEnvironment environment;
  final String apiBaseUrl;

  factory AppConfig.dev() {
    return const AppConfig(
      environment: AppEnvironment.dev,
      apiBaseUrl: String.fromEnvironment(
        'API_BASE_URL',
        defaultValue: 'http://10.0.2.2:5000',
      ),
    );
  }
}

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.dev();
});
