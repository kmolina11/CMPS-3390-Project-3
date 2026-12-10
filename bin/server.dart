import 'dart:io';

import 'package:shelf/shelf_io.dart' as shelf_io;
import '../lib/backend/app.dart';
import '../lib/backend/config/app_config.dart';

Future<void> main() async {
  final config = await AppConfig.load();
  final handler = createHandler(config: config);

  final server = await shelf_io.serve(
    handler,
    InternetAddress(config.host),
    config.port,
  );

  print('Travel backend is running at http://${config.host}:${server.port}');
  print('OpenTripMap: ${config.hasOpenTripMapApiKey ? 'configured' : 'NOT CONFIGURED'}');
  print('Press Ctrl+C to stop the server.');
}
