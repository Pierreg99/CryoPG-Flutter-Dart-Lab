import 'dart:convert';
import 'package:cryo_core/cryo_core.dart';
import 'package:idb_shim/idb_browser.dart';
import 'task_store.dart';

Future<DashboardStore> openDashboardStore() async {
  if (!idbFactoryWebSupported) throw UnsupportedError('IndexedDB unavailable');
  return IndexedDashboardStore.open(idbFactoryWeb);
}

final class IndexedDashboardStore implements DashboardStore {
  IndexedDashboardStore._(this._db);
  final Database _db;
  static const _store = 'tasks';

  static Future<IndexedDashboardStore> open(IdbFactory factory,
      {String name = 'cryo_dashboard_v1'}) async {
    final db = await factory.open(name, version: 1, onUpgradeNeeded: (event) {
      event.database.createObjectStore(_store);
    });
    return IndexedDashboardStore._(db);
  }

  @override
  String get label => 'IndexedDB';

  @override
  Future<List<LabTask>> load() async {
    final tx = _db.transaction(_store, idbModeReadOnly);
    final raw = await tx.objectStore(_store).getAll();
    await tx.completed;
    return raw.map((entry) => LabTask.fromJson(
      jsonDecode(entry as String) as Map<String, dynamic>,
    )).toList();
  }

  @override
  Future<void> put(LabTask task) async {
    final checked = LabTask.fromJson(task.toJson());
    final tx = _db.transaction(_store, idbModeReadWrite);
    await tx.objectStore(_store).put(jsonEncode(checked.toJson()), checked.id);
    await tx.completed;
  }

  @override
  void close() => _db.close();
}
