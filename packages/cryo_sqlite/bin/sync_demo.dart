import 'dart:io';
import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_sqlite/cryo_sqlite.dart';

Future<void> main() async {
  final dir = Directory.systemTemp.createTempSync('cryo-sync-demo-');
  final source = SqliteTaskStore.open('${dir.path}/local.db');
  final remote = SqliteTaskStore.open('${dir.path}/receiver.db');
  try {
    source.put(const LabTask(id: 'demo', title: 'Persistent sync'));
    await source.flush((id, task) async => remote.receive(id, task));
    stdout.writeln(remote.load().encode());
    stdout.writeln('Pending: ${source.pending}');
  } finally {
    source.close();
    remote.close();
    dir.deleteSync(recursive: true);
  }
}
