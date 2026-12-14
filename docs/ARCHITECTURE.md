# Architecture / Architektur
```mermaid
flowchart TD
  Dashboard --> Core
  Dashboard --> Design
  CLI --> Core
  REST --> Core
  Benchmark --> Core
  Flame --> Motion
  Integrations --> OfflineAdapter
```
The pure Dart domain owns immutable task data; Flutter owns rendering and local state. UI and CLI share JSON behavior; backend exposes a read-only local API. The outbox retains failed events in memory. / Dart-Domäne hält unveränderliche Aufgaben; Flutter verwaltet Darstellung und lokalen Zustand. UI, CLI und Backend nutzen das Kernmodell; die Outbox behält fehlgeschlagene Ereignisse im Speicher.

Not connected: dashboard to backend, real providers, persistent database, native bridges and authentication. / Noch nicht verbunden: Dashboard und Server, echte Anbieter, persistente Datenbank, native Bridges und Authentifizierung.

Evolution / Ausbau: repository interface → persistent store → authenticated transport → conflict handling → platform plugins. Validate data at boundaries, use least privilege and avoid secrets in logs. / Daten an Schnittstellen validieren, minimale Rechte und keine Geheimnisse in Logs.
