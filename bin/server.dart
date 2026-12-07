// Starts the backend HTTP server.
import 'dart:io';
import 'dart:developer' as developer;

import 'package:shelf/shelf_io.dart' as shelf_io;

import 'package:project_3/backend/app.dart';
import 'package:project_3/backend/config/app_config.dart';

Future<void> main() async {
  final config = await AppConfig.load();
  final handler = createHandler();

  final server = await shelf_io.serve(
    handler,
    InternetAddress(config.host),
    config.port,
  );

  developer.log(
    'Sidequest backend is running at http://${config.host}:${server.port}',
    name: 'sidequest.server',
  );
  developer.log('Press Ctrl+C to stop the server.', name: 'sidequest.server');
}
