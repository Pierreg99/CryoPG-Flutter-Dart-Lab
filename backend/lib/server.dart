import 'dart:convert';
import 'dart:io';
import 'package:cryo_core/cryo_core.dart';

/// Local demonstration only. Deliberately no remote bind or mutation endpoints.
Future<HttpServer> startServer({int port = 8080}) async {
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  final board = sampleBoard();
  server.listen((request) async {
    final response = request.response;
    response.headers.contentType = ContentType.json;
    response.headers.set('X-Content-Type-Options', 'nosniff');
    try {
      if (request.method != 'GET') {
        response.statusCode = HttpStatus.methodNotAllowed;
        response.headers.set('Allow', 'GET');
        response.write(jsonEncode({'error': 'method not allowed'}));
      } else if (request.uri.path == '/health') {
        response.write(jsonEncode({'status': 'ok'}));
      } else if (request.uri.path == '/tasks') {
        response.write(board.encode());
      } else {
        response.statusCode = HttpStatus.notFound;
        response.write(jsonEncode({'error': 'not found'}));
      }
    } finally {
      await response.close();
    }
  });
  return server;
}
