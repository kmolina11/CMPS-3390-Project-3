// Configures the server's host and port.
import 'dart:io';

class AppConfig {
  final String host;
  final int port;

  const AppConfig({
    required this.host,
    required this.port,
  });

  static Future<AppConfig> load({String envFilePath = '.env'}) async {
    final fileValues = <String, String>{};
    final envFile = File(envFilePath);

    if (await envFile.exists()) {
      final lines = await envFile.readAsLines();
      for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || trimmed.startsWith('#')) continue;

        final separator = trimmed.indexOf('=');
        if (separator <= 0) continue;

        final key = trimmed.substring(0, separator).trim();
        final value = trimmed.substring(separator + 1).trim();
        fileValues[key] = value;
      }
    }

    // Operating-system environment variables take priority over .env values.
    final host = Platform.environment['HOST'] ?? fileValues['HOST'] ?? '127.0.0.1';
    final portText = Platform.environment['PORT'] ?? fileValues['PORT'] ?? '3000';
    final port = int.tryParse(portText) ?? 3000;

    return AppConfig(host: host, port: port);
  }
}
