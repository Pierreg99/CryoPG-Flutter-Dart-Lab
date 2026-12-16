# Flutter & Dart Masterclass — English
[Deutsch](MASTERCLASS.de.md) · [Roadmap](ROADMAP.md)

Use Flutter 3.50.0 and Dart from its SDK. Work on one exercise at a time; run analysis and tests before moving on.

| Module | Practical exercise | Acceptance |
| --- | --- | --- |
| 1. Dart types | Extend LabTask without breaking JSON decoding in packages/cryo_core | Round trip and invalid data tests |
| 2. Async | Simulate delivery failure in Outbox | FIFO and retry tests |
| 3. Flutter | Add a dashboard card using material_ui | Widget test and keyboard semantics |
| 4. State | Keep domain changes independent of widgets | Core and dashboard regression |
| 5. Design | Add a token to cryo_design, verify light/dark | Theme test, visual review |
| 6. Backend | Add a read-only route with status codes | Loopback HTTP test |
| 7. SQLite | Persist a task and outbox event atomically | Close, reopen, assert state and pending event |
| 8. Sync | Simulate lost acknowledgement, replay to second database | One receiver receipt; pending clears after success |
| 9. PWA | Build locally and generate static asset inventory | Served on HTTPS or localhost; reload offline after worker activation |
| 10. Games | Change Flame motion speed and test overshoot | Deterministic motion tests |
| 11. Native | Generate one platform host with safe scaffold tool | Build on supported OS, test on device |
| 12. Release | Review exact CI SHA and dependency locks | No merge before green evidence |

## Lab commands
From each package directory: `dart pub get && dart test` (Dart), or `flutter pub get && flutter test` (Flutter).

SQLite lab: from `packages/cryo_sqlite`, install the native SQLite shared library if necessary, then `dart run bin/sync_demo.dart` after dependency resolution. The demo uses temporary local files; the regression tests explicitly reopen persistent databases. No provider, network or credentials are required.

Dashboard PWA: from `apps/dashboard`, run `flutter build web --no-web-resources-cdn`, then `python3 ../../tools/prepare_pwa.py build/web` and `python3 -m http.server 8080 --directory build/web`. Open localhost, inspect service worker activation, reload, go offline and reload again. Browser verification remains a separate acceptance gate.

Do not put credentials in the client or commit signing keys. The SQLite synchronization lab is separate from dashboard state; actual multi-device transport and conflict resolution are not implemented.

## Wave 04: persistent dashboard
Open the dashboard, change a task, close and reopen. Inspect SQLite or IndexedDB. Execute the browser storage test and three-way merge tests. Deliberately produce a title conflict; do not overwrite either edit. See [Wave 04](WAVE-04.md).
