# Flutter & Dart Masterclass — Deutsch
[English](MASTERCLASS.en.md) · [Roadmap](ROADMAP.md)

Verwende Flutter 3.50.0 mit integriertem Dart-SDK. Bearbeite je eine Übung und führe Analyse und Tests aus.

| Modul | Praxisübung | Abnahme |
| --- | --- | --- |
| 1. Dart-Typen | LabTask in packages/cryo_core erweitern, JSON-Vertrag erhalten | Rundlauf und Negativtests |
| 2. Async | Versandfehler in Outbox simulieren | FIFO und Wiederholung testen |
| 3. Flutter | Dashboard-Karte mit material_ui ergänzen | Widget-Test und Tastatursemantik |
| 4. Zustand | Domänenlogik von Widgets trennen | Core- und Dashboard-Regression |
| 5. Design | Token in cryo_design ergänzen | Theme-Test und Sichtprüfung |
| 6. Backend | Lesenden Endpunkt mit Statuscodes ergänzen | Loopback-HTTP-Test |
| 7. SQLite | Aufgabe und Outbox-Ereignis atomar speichern | Datenbank schließen, öffnen und Zustand prüfen |
| 8. Sync | Verlorene Bestätigung simulieren und Ereignis erneut zustellen | Empfänger dedupliziert, Outbox leert sich |
| 9. PWA | Lokalen Build und Asset-Inventar erzeugen | HTTPS/localhost, Offline-Neuladen nach Aktivierung |
| 10. Spiele | Flame-Bewegung und Überschwingen testen | Deterministische Tests |
| 11. Native | Einen Plattform-Host isoliert erzeugen | Build auf passendem OS, Gerätetest |
| 12. Release | CI-SHA und Dependency-Locks prüfen | Kein Merge ohne grüne Nachweise |

## Befehle
Je Paket: `dart pub get && dart test` oder `flutter pub get && flutter test`.

SQLite: Im Ordner `packages/cryo_sqlite` bei Bedarf die native SQLite-Bibliothek installieren, Abhängigkeiten auflösen und `dart run bin/sync_demo.dart` ausführen. Die Demo nutzt temporäre lokale Dateien, Tests öffnen persistente Datenbanken erneut. Kein Netzwerk und keine Zugangsdaten.

PWA: In `apps/dashboard` zuerst `flutter build web --no-web-resources-cdn`, dann `python3 ../../tools/prepare_pwa.py build/web` und `python3 -m http.server 8080 --directory build/web`. Localhost öffnen, Service-Worker-Aktivierung prüfen, neu laden, offline schalten und erneut laden. Browserabnahme ist ein eigenes Gate.

Keine Zugangsdaten im Client oder Signaturschlüssel im Repository. Das SQLite-Sync-Lab ist noch nicht mit dem Dashboard verbunden; echte Geräte-Synchronisation und Konfliktauflösung fehlen.

## Wave 04: persistentes Dashboard
Aufgabe ändern, App schließen und neu öffnen. SQLite bzw. IndexedDB prüfen. Browser-Speichertest und Drei-Wege-Merge-Tests ausführen. Titelkonflikt erzeugen und keine Änderung still überschreiben. Siehe [Wave 04](WAVE-04.md).
