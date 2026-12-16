import 'cryo_core.dart';

/// Explicit three-way merge. No automatic overwrite of a divergent field.
final class TaskMerge {
  const TaskMerge(this.task, this.conflicts);
  final LabTask? task;
  final List<String> conflicts;
}

TaskMerge mergeTask(LabTask base, LabTask local, LabTask remote) {
  for (final task in [base, local, remote]) {
    LabTask.fromJson(task.toJson());
    if (task.id != base.id) throw ArgumentError('Task identities differ');
  }
  final conflicts = <String>[];
  T field<T>(String name, T original, T left, T right) {
    if (left == right || right == original) return left;
    if (left == original) return right;
    conflicts.add(name);
    return original;
  }
  final title = field('title', base.title, local.title, remote.title);
  final done = field('done', base.done, local.done, remote.done);
  return TaskMerge(conflicts.isEmpty
      ? LabTask(id: base.id, title: title, done: done) : null,
      List.unmodifiable(conflicts));
}
