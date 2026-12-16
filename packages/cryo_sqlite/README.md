# Native SQLite sync lab / Natives SQLite-Sync-Lab
Run `dart pub get && dart test` on a native Dart host with SQLite shared library (Linux CI installs libsqlite3-0). Run `dart run bin/sync_demo.dart` for a two-store local round trip.

Atomic task plus outbox, durable FIFO, idempotent receiver receipts, at-least-once delivery, no network. / Atomare Aufgabe plus Outbox, persistente FIFO, deduplizierte Empfängerquittungen, mindestens einmalige Zustellung, kein Netzwerk.

One owner per database, upsert in delivery order, no multi-writer conflict policy, no encryption or auth, no browser SQLite binding. This is not integrated into dashboard or REST backend. / Ein Eigentümer pro Datenbank, Upsert in Zustellreihenfolge, keine Konfliktstrategie, Verschlüsselung, Authentifizierung oder Browser-SQLite. Noch nicht in Dashboard oder REST integriert.
