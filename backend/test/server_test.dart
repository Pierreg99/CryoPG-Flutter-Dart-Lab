import 'dart:convert';
import 'dart:io';
import 'package:cryo_backend/server.dart';
import 'package:test/test.dart';

void main() {
  test('loopback health, tasks, missing route and method rejection', () async {
    final server = await startServer(port: 0);
    final client = HttpClient();
    addTearDown(() async {
      client.close(force: true);
      await server.close(force: true);
    });
    Future<(int, Object?)> call(String path, [String method = 'GET']) async {
      final request = await client.openUrl(method,
        Uri.parse('http://127.0.0.1:${server.port}$path'));
      final response = await request.close();
      final body = await utf8.decoder.bind(response).join();
      return (response.statusCode, jsonDecode(body));
    }
    final health = await call('/health');
    expect(health.$1, 200);
    expect(health.$2, {'status': 'ok'});
    final tasks = await call('/tasks');
    expect(tasks.$1, 200);
    expect(tasks.$2, hasLength(3));
    expect((await call('/missing')).$1, 404);
    expect((await call('/tasks', 'POST')).$1, 405);
  });
}
