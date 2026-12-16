import 'dart:async';
import 'dart:io';
import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_sqlite/cryo_sqlite.dart';
import 'package:test/test.dart';

void main() {
  late Directory dir;
  late SqliteTaskStore source;
  late SqliteTaskStore receiver;
  const task = LabTask(id: 'a', title: 'SQLite');
  setUp(() {
    dir = Directory.systemTemp.createTempSync('cryo-sqlite-');
    source = SqliteTaskStore.open('${dir.path}/source.db');
    receiver = SqliteTaskStore.open('${dir.path}/receiver.db');
  });
  tearDown(() {
    source.close();
    receiver.close();
    dir.deleteSync(recursive: true);
  });
  test('task and event persist after close and reopen', () {
    source.put(task);
    source.close();
    source = SqliteTaskStore.open('${dir.path}/source.db');
    expect(source.pending, 1);
    expect(source.load().tasks.single.title, 'SQLite');
  });
  test('FIFO sync and acknowledgements survive restart', () async {
    source.put(task);
    source.put(task.toggle());
    source.close();
    source = SqliteTaskStore.open('${dir.path}/source.db');
    await source.flush((id, value) async => receiver.receive(id, value));
    expect(source.pending, 0);
    expect(receiver.load().tasks.single.done, isTrue);
    source.close();
    source = SqliteTaskStore.open('${dir.path}/source.db');
    expect(source.pending, 0);
  });
  test('failed acknowledgement remains pending and replay is idempotent', () async {
    source.put(task);
    await expectLater(source.flush((id, value) async {
      receiver.receive(id, value);
      throw StateError('lost acknowledgement');
    }), throwsStateError);
    expect(source.pending, 1);
    source.close();
    source = SqliteTaskStore.open('${dir.path}/source.db');
    receiver.close();
    receiver = SqliteTaskStore.open('${dir.path}/receiver.db');
    await source.flush((id, value) async => receiver.receive(id, value));
    expect(receiver.load().tasks.length, 1);
    expect(source.pending, 0);
  });
  test('invalid input, mismatched replay and concurrent flush rejected', () async {
    expect(() => source.put(const LabTask(id: '', title: 'invalid')),
      throwsFormatException);
    expect(source.pending, 0);
    final id = source.put(task);
    receiver.receive(id, task);
    expect(() => receiver.receive(id, task.toggle()), throwsStateError);
    expect(receiver.load().tasks.single.done, isFalse);
    final gate = Completer<void>();
    final running = source.flush((_, __) => gate.future);
    await expectLater(source.flush((_, __) async {}), throwsStateError);
    expect(source.close, throwsStateError);
    gate.complete();
    await running;
  });
}
