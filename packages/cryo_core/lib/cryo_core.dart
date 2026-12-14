import 'dart:convert';

/// Immutable task model. IDs are local identifiers, not credentials.
final class LabTask {
  const LabTask({required this.id, required this.title, this.done = false});
  final String id;
  final String title;
  final bool done;

  factory LabTask.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final title = json['title'];
    final done = json['done'];
    if (id is! String || id.trim().isEmpty ||
        title is! String || title.trim().isEmpty || done is! bool) {
      throw const FormatException('Invalid task');
    }
    return LabTask(id: id, title: title, done: done);
  }

  Map<String, Object?> toJson() => {'id': id, 'title': title, 'done': done};
  LabTask toggle() => LabTask(id: id, title: title, done: !done);
}

final class TaskBoard {
  TaskBoard(Iterable<LabTask> initial) : _tasks = List.of(initial) {
    if (_tasks.map((task) => task.id).toSet().length != _tasks.length) {
      throw ArgumentError('Duplicate task IDs');
    }
  }
  final List<LabTask> _tasks;
  List<LabTask> get tasks => List.unmodifiable(_tasks);
  int get completed => _tasks.where((task) => task.done).length;
  double get progress => _tasks.isEmpty ? 0.0 : completed / _tasks.length;

  void toggle(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index < 0) throw ArgumentError.value(id, 'id', 'Unknown task');
    _tasks[index] = _tasks[index].toggle();
  }

  String encode() => jsonEncode(_tasks.map((task) => task.toJson()).toList());
  factory TaskBoard.decode(String payload) {
    final decoded = jsonDecode(payload);
    if (decoded is! List) throw const FormatException('Expected task list');
    return TaskBoard(decoded.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Expected task object');
      }
      return LabTask.fromJson(item);
    }));
  }
}

/// FIFO, in-memory outbox with acknowledge-on-success semantics.
/// Persistence, retries across restarts and conflict resolution are separate gates.
final class Outbox<T> {
  final List<T> _items = [];
  bool _flushing = false;
  int get pending => _items.length;
  void enqueue(T item) => _items.add(item);

  Future<void> flush(Future<void> Function(T) send) async {
    if (_flushing) throw StateError('Flush already in progress');
    _flushing = true;
    try {
      while (_items.isNotEmpty) {
        await send(_items.first);
        _items.removeAt(0);
      }
    } finally {
      _flushing = false;
    }
  }
}

TaskBoard sampleBoard() => TaskBoard(const [
  LabTask(id: 'dart', title: 'Dart core', done: true),
  LabTask(id: 'ui', title: 'Flutter UI'),
  LabTask(id: 'ci', title: 'CI validation'),
]);
