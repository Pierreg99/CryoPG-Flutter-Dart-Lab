import 'dart:io';
import 'package:cryo_backend/server.dart';

Future<void> main(List<String> args) async {
  final port = args.isEmpty ? 8080 : int.tryParse(args.first);
  if (port == null || port < 0 || port > 65535) {
    stderr.writeln('Usage: dart run bin/server.dart [port 0..65535]');
    exitCode = 64;
    return;
  }
  final server = await startServer(port: port);
  stdout.writeln('Listening on http://127.0.0.1:${server.port}');
}
