import 'package:cryo_core/cryo_core.dart';

abstract interface class DashboardStore {
  String get label;
  Future<List<LabTask>> load();
  Future<void> put(LabTask task);
  void close();
}

TaskBoard restoreBoard(Iterable<LabTask> stored) {
  final entries = {for (final task in sampleBoard().tasks) task.id: task};
  for (final task in stored) {
    final checked = LabTask.fromJson(task.toJson());
    entries[checked.id] = checked;
  }
  return TaskBoard(entries.values);
}
