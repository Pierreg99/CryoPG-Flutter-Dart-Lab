# Quickstart / Schnellstart
Install Flutter 3.50.0 and platform tooling; run `flutter doctor`. / Flutter 3.50.0 und Plattformwerkzeuge installieren; `flutter doctor` ausführen. Dart SDK minimum is 3.4; dependencies may require newer versions. / Mindest-SDK 3.4; Abhängigkeiten können neuer sein.

## Dashboard / Flame
From repository root / Vom Repository-Stamm:
```sh
cd apps/dashboard
flutter pub get
flutter test
flutter run -d chrome
```
For Flame, use `apps/flame_demo`. Web hosts are checked in. / Für Flame den Pfad `apps/flame_demo` verwenden. Web-Hosts sind eingecheckt.
From the repository root, generate a missing host with `python tools/scaffold_platform.py apps/dashboard android` (replace android with ios, linux, macos or windows). The script copies only the platform directory and refuses overwrite. / Fehlenden Host vom Repository-Stamm generieren; das Skript kopiert nur den Plattformordner und überschreibt nichts. Build only on supported hosts; iOS/macOS need macOS and Xcode; Windows needs Windows and Visual Studio C++ tooling; Linux needs its native build tools. Android needs SDK/JDK. / Native Hosts generieren, nur auf passenden Betriebssystemen bauen. Check generated diffs; signing is not configured. / Generierte Änderungen prüfen; Signierung ist nicht eingerichtet.

## Dart
```sh
cd packages/cryo_core
dart pub get
dart test
```
From root again / Wieder vom Stamm:
```sh
cd backend
dart pub get
dart run bin/server.dart
```
In another terminal / In einem weiteren Terminal:
```sh
curl http://127.0.0.1:8080/health
curl http://127.0.0.1:8080/tasks
```
CLI: from `tools/cryo_cli`, run `dart pub get`, then `dart run bin/cryo.dart`. Optional JSON file argument. / Optional eine JSON-Datei angeben.
For dependency-aware tests run commands from each package. / Tests im jeweiligen Paketordner ausführen.

For the SQLite and PWA labs see [Masterclass EN](MASTERCLASS.en.md) / [Masterclass DE](MASTERCLASS.de.md).
