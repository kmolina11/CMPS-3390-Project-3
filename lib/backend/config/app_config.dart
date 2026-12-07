import 'dart:io';

class AppConfig {
  final String host;
  final int port;
  final String openTripMapApiKey;

  const AppConfig({
    required this.host,
    required this.port,
    required this.openTripMapApiKey,
  });

  static AppConfig load() {
    final values = <String, String>{};

    final envFile = File('.env');
    if (envFile.existsSync()) {
      for (final line in envFile.readAsLinesSync()) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || trimmed.startsWith('#') || !trimmed.contains('=')) {
          continue;
        }
        final splitAt = trimmed.indexOf('=');
        values[trimmed.substring(0, splitAt).trim()] =
            trimmed.substring(splitAt + 1).trim();
      }
    }

    String read(String key, String fallback) =>
        Platform.environment[key] ?? values[key] ?? fallback;

    return AppConfig(
      host: read('HOST', '127.0.0.1'),
      port: int.tryParse(read('PORT', '3000')) ?? 3000,
      openTripMapApiKey: read('OPENTRIPMAP_API_KEY', ''),
    );
  }
}