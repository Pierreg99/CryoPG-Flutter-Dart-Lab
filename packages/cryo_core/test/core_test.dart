import 'package:cryo_core/cryo_core.dart';
import 'package:test/test.dart';

void main() {
  test('toggle, progress, round trip and read-only state', () {
    final board = sampleBoard();
    board.toggle('ui');
    expect(board.completed, 2);
    expect(board.progress, closeTo(2 / 3, 0.001));
    expect(TaskBoard.decode(board.encode()).encode(), board.encode());
    expect(() => board.tasks.clear(), throwsUnsupportedError);
    expect(() => board.toggle('unknown'), throwsArgumentError);
  });
  test('empty, duplicate and malformed input', () {
    expect(TaskBoard([]).progress, 0);
    expect(() => TaskBoard.decode('{}'), throwsFormatException);
    expect(() => TaskBoard.decode('[{"id": 1}]'), throwsFormatException);
    expect(() => TaskBoard([const LabTask(id: 'a', title: 'A'),
      const LabTask(id: 'a', title: 'B')]), throwsArgumentError);
  });
  test('outbox preserves failed item and retries in order', () async {
    final outbox = Outbox<int>()..enqueue(1)..enqueue(2);
    await expectLater(outbox.flush((_) async => throw StateError('offline')),
        throwsStateError);
    expect(outbox.pending, 2);
    final delivered = <int>[];
    await outbox.flush((item) async { delivered.add(item); });
    expect(delivered, [1, 2]);
    expect(outbox.pending, 0);
  });
}
