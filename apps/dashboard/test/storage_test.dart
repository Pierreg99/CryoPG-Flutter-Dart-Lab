import 'dart:io';
import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_dashboard/storage/store_native.dart';
import 'package:cryo_dashboard/storage/task_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SQLite adapter restores changed task after restart', () async {
    final directory = Directory.systemTemp.createTempSync('cryo-dashboard-');
    final path = '${directory.path}/dashboard.db';
    var store = NativeDashboardStore.open(path);
    try {
      final board = restoreBoard(await store.load());
      expect(board.completed, 1);
      await store.put(board.tasks.firstWhere((task) => task.id == 'ui').toggle());
      store.close();
      store = NativeDashboardStore.open(path);
      final restored = restoreBoard(await store.load());
      expect(restored.completed, 2);
      expect(restored.tasks.map((task) => task.id), ['dart', 'ui', 'ci']);
    } finally {
      store.close();
      directory.deleteSync(recursive: true);
    }
  });

  test('stored overrides preserve defaults and reject invalid data', () {
    final board = restoreBoard([const LabTask(id: 'ui', title: 'UI', done: true)]);
    expect(board.tasks.length, 3);
    expect(board.completed, 2);
    expect(() => restoreBoard([const LabTask(id: '', title: 'bad')]),
        throwsFormatException);
  });
}
