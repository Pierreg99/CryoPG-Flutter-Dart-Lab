@TestOn('browser')
library;

import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_dashboard/storage/store_web.dart';
import 'package:cryo_dashboard/storage/task_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:idb_shim/idb_browser.dart';

void main() {
  test('real IndexedDB preserves edits across connection reopen', () async {
    final name = 'cryo-test-${DateTime.now().microsecondsSinceEpoch}';
    final factory = idbFactoryWeb;
    var store = await IndexedDashboardStore.open(factory, name: name);
    try {
      await store.put(const LabTask(id: 'ui', title: 'Flutter UI', done: true));
      store.close();
      store = await IndexedDashboardStore.open(factory, name: name);
      expect(restoreBoard(await store.load()).completed, 2);
    } finally {
      store.close();
      await factory.deleteDatabase(name);
    }
  });
}
