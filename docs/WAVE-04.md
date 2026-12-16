# Wave 04 — Dashboard persistence / Dashboard-Persistenz
Baseline main `f36ad7bb8727d4ebe768b6b7ce980f413350bbb1`: [CI run 49806567270](https://github.com/Pierreg99/Flutter-Dart-OM/actions/runs/49806567270), 10/10 jobs passed. Wave 03 PR #3 merged before this session.

## Scope and design
Platform-selected DashboardStore opens native SQLite in application support storage or genuine browser IndexedDB, no silent fallback. Native writes reuse atomic task/outbox storage; browser writes commit task overrides in IndexedDB. UI changes only after successful write, serializes saves and reports failures. The new pure Dart three-way merge combines independent edits and returns explicit conflicts without overwriting divergent fields. It is not yet attached to a transport or persisted conflict ledger.

DE: SQLite und IndexedDB werden nach Plattform gewählt. Anzeige erst nach erfolgreichem Commit aktualisieren; Fehler lassen Aufgaben unverändert. Drei-Wege-Merge liefert Konflikte statt stiller Überschreibung. Native Outbox bleibt lokal; Web-Outbox, Mehrgeräteprotokoll, Authentifizierung, Konflikt-UI, Datenbankverschlüsselung und PWA-Offlinetest bleiben offen.

## Reproduce / Reproduzieren
- In apps/dashboard: `flutter pub get`, `flutter analyze`, `flutter test`, `flutter test --platform chrome test/web/indexeddb_test.dart`.
- In packages/cryo_core: `dart pub get && dart test`.
- Browser test reopens real IndexedDB; not a full deployed-PWA E2E.
- Eight new test cases authored: two native/restore, two widget, one Chrome and three merge. Historical gates retained. New runtime evidence NOT_RUN at authoring (local Dart/Flutter unavailable). Native device loading and Android SQLite library remain verification gates.

Dependency choices: path_provider 2.1.5, idb_shim 2.11.5, sqlite3_flutter_libs 0.5.42 (compatibility with existing sqlite3 2.x; not latest major). Resolved lockfiles still required. One bounded implementation, no merge, no manual paid execution.

## CI recovery / CI-Nachbesserung
Run [49869032377](https://github.com/Pierreg99/Flutter-Dart-OM/actions/runs/49869032377) at `39ee4e0ae911885f9252e9299998aa3e9318d2cd`: nine of ten jobs succeeded. Dashboard job 153673948620 resolved dependencies, reported no analyzer issues, passed all five VM/widget tests, compiled the web application and generated the PWA inventory. Chrome failed before test execution: generated entry point imported `org-dartlang-app:///../browser_test/indexeddb_test.dart`; file not found. Move the test beneath `test/web/`, annotate the suite `@TestOn('browser')` and explicitly run its new path in Chrome. Keep the existing VM suite and web build. Fix is authored; new SHA verification required.

DE: 9/10 Jobs erfolgreich; Dashboard-Analyse, fünf native/Widget-Tests und Web-Build erfolgreich. Browser-Test scheiterte vor Ausführung am Testpfad. Pfad korrigiert, keine Prüfungen deaktiviert. Erneute CI-Abnahme erforderlich.
