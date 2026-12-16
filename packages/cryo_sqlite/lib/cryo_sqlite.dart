import 'dart:convert';
import 'dart:math';
import 'package:cryo_core/cryo_core.dart';
import 'package:sqlite3/sqlite3.dart';

/// Native Dart/SQLite prototype. Single owner per database; no network transport.
final class SqliteTaskStore {
  SqliteTaskStore._(this._db);
  final Database _db;
  final _random = Random.secure();
  bool _flushing = false;
  bool _closed = false;

  factory SqliteTaskStore.open(String path) {
    final db = sqlite3.open(path);
    try {
      db.execute('PRAGMA busy_timeout = 5000');
      final version = db.select('PRAGMA user_version').single.values.first;
      if (version != 0 && version != 1) {
        throw StateError('Unsupported database schema: $version');
      }
      db.execute('BEGIN IMMEDIATE');
      try {
        db.execute('CREATE TABLE IF NOT EXISTS tasks (id TEXT PRIMARY KEY NOT NULL, payload TEXT NOT NULL)');
        db.execute('CREATE TABLE IF NOT EXISTS outbox (seq INTEGER PRIMARY KEY AUTOINCREMENT, event_id TEXT UNIQUE NOT NULL, payload TEXT NOT NULL)');
        db.execute('CREATE TABLE IF NOT EXISTS receipts (event_id TEXT PRIMARY KEY NOT NULL, payload TEXT NOT NULL)');
        db.execute('PRAGMA user_version = 1');
        db.execute('COMMIT');
      } catch (_) {
        db.execute('ROLLBACK');
        rethrow;
      }
      return SqliteTaskStore._(db);
    } catch (_) {
      db.dispose();
      rethrow;
    }
  }

  T _transaction<T>(T Function() work) {
    if (_closed) throw StateError('Store closed');
    _db.execute('BEGIN IMMEDIATE');
    try {
      final result = work();
      _db.execute('COMMIT');
      return result;
    } catch (_) {
      _db.execute('ROLLBACK');
      rethrow;
    }
  }

  String _encode(LabTask task) =>
      jsonEncode(LabTask.fromJson(task.toJson()).toJson());

  void _save(LabTask task, String payload) => _db.execute(
    'INSERT INTO tasks(id,payload) VALUES(?,?) ON CONFLICT(id) DO UPDATE SET payload=excluded.payload',
    [task.id, payload],
  );

  TaskBoard load() => TaskBoard(_db.select('SELECT payload FROM tasks ORDER BY id')
      .map((row) => LabTask.fromJson(jsonDecode(row['payload'] as String)
          as Map<String, dynamic>)));

  int get pending => _db.select('SELECT COUNT(*) AS n FROM outbox').single['n'] as int;

  /// Save the state and enqueue its event in one durable transaction.
  String put(LabTask task) {
    final payload = _encode(task);
    final id = List.generate(16, (_) => _random.nextInt(256)
      .toRadixString(16).padLeft(2, '0')).join();
    return _transaction(() {
      _save(task, payload);
      _db.execute('INSERT INTO outbox(event_id,payload) VALUES(?,?)', [id, payload]);
      return id;
    });
  }

  /// Receiver applies an event and receipt atomically. Duplicate deliveries
  /// are harmless; an ID reused for different content is rejected.
  void receive(String id, LabTask task) {
    if (!RegExp(r'^[0-9a-f]{32}$').hasMatch(id)) {
      throw const FormatException('Invalid event ID');
    }
    final payload = _encode(task);
    _transaction(() {
      final previous = _db.select('SELECT payload FROM receipts WHERE event_id=?', [id]);
      if (previous.isNotEmpty) {
        if (previous.single['payload'] != payload) {
          throw StateError('Event ID collision');
        }
        return;
      }
      _save(task, payload);
      _db.execute('INSERT INTO receipts(event_id,payload) VALUES(?,?)', [id, payload]);
    });
  }

  /// At-least-once delivery; a failed acknowledgement leaves the event pending.
  /// Receiver deduplication handles a crash between apply and acknowledgement.
  Future<void> flush(Future<void> Function(String, LabTask) deliver) async {
    if (_closed || _flushing) throw StateError('Store closed or flush active');
    _flushing = true;
    try {
      while (true) {
        final rows = _db.select('SELECT event_id,payload FROM outbox ORDER BY seq LIMIT 1');
        if (rows.isEmpty) return;
        final row = rows.single;
        final id = row['event_id'] as String;
        final task = LabTask.fromJson(jsonDecode(row['payload'] as String)
            as Map<String, dynamic>);
        await deliver(id, task);
        _transaction(() => _db.execute('DELETE FROM outbox WHERE event_id=?', [id]));
      }
    } finally {
      _flushing = false;
    }
  }

  void close() {
    if (_flushing) throw StateError('Cannot close during flush');
    if (!_closed) {
      _closed = true;
      _db.dispose();
    }
  }
}
