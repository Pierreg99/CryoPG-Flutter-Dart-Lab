import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_sqlite/cryo_sqlite.dart';
import 'package:path_provider/path_provider.dart';
import 'task_store.dart';

Future<DashboardStore> openDashboardStore() async {
  final directory = await getApplicationSupportDirectory();
  await directory.create(recursive: true);
  return NativeDashboardStore.open('${directory.path}/cryo_dashboard.db');
}

final class NativeDashboardStore implements DashboardStore {
  NativeDashboardStore._(this._store);
  factory NativeDashboardStore.open(String path) =>
      NativeDashboardStore._(SqliteTaskStore.open(path));
  final SqliteTaskStore _store;

  @override
  String get label => 'SQLite';
  @override
  Future<List<LabTask>> load() async => _store.load().tasks;
  @override
  Future<void> put(LabTask task) async {
    _store.put(task);
  }
  @override
  void close() => _store.close();
}
