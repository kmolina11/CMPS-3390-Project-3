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

  bool get hasOpenTripMapApiKey => openTripMapApiKey.trim().isNotEmpty;
  /// Loads the application configuration from the environment or a .env file.
  static Future<AppConfig> load({String envFilePath = '.env'}) async {
    final fileValues = <String, String>{};
    final envFile = File(envFilePath);
    /// Checks if the .env file exists and reads its contents if available.
    if (await envFile.exists()) {
      final lines = await envFile.readAsLines();
      for (final line in lines) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
        /// Skips empty lines and comments in the .env file.
        final separator = trimmed.indexOf('=');
        if (separator <= 0) continue;
        /// Extracts the key and value from the line.
        final key = trimmed.substring(0, separator).trim();
        final value = trimmed.substring(separator + 1).trim();
        fileValues[key] = value;
      }
    }
    /// Loads the application configuration from the environment variables or the .env file, providing default values if necessary.
    final host = Platform.environment['HOST'] ?? fileValues['HOST'] ?? '127.0.0.1';
    final portText = Platform.environment['PORT'] ?? fileValues['PORT'] ?? '3000';
    final apiKey = Platform.environment['OPENTRIPMAP_API_KEY'] ??
        fileValues['OPENTRIPMAP_API_KEY'] ??
        '';
    final port = int.tryParse(portText) ?? 3000;
    /// Parses the port number from the environment or .env file, defaulting to 3000 if parsing fails.
    return AppConfig(
      host: host,
      port: port,
      openTripMapApiKey: apiKey,
    );
  }
}
