# 20-phase ledger / 20-Phasen-Register
All phases have a foundation deliverable or an explicit next gate. No phase is declared production complete. / Alle Phasen enthalten eine Grundlage oder ein explizites nächstes Gate. Keine Phase ist als produktionsfertig freigegeben.

| Phase | Module / Modul | Evidence and remaining work |
| --- | --- | --- |
| 01 | Foundation / Grundstruktur | Source tree, independent packages; runtime unverified |
| 02 | README / README | SVG assets, linked CTA navigation, DE/EN |
| 03 | Dart language / Dart-Sprache | Typed models, records in tests, async outbox, CLI |
| 04 | Flutter framework / Flutter-Framework | Material 3 dashboard, widget tests |
| 05 | Architecture / Architektur | Domain/UI separation; advanced state management deferred |
| 06 | Design system / Designsystem | Shared light/dark theme; full component library deferred |
| 07 | Mobile / Mobil | Host generation documented; APK debug CI configured |
| 08 | Desktop / Desktop | Host generation documented; Linux/Windows/macOS build workflow |
| 09 | Web/PWA / Web/PWA | Web build CI; offline PWA behavior deferred |
| 10 | Backend / Backend | Loopback GET routes and HTTP tests; microservices/WebSockets deferred |
| 11 | Offline data / Offline-Daten | In-memory outbox; SQLite/persistent sync deferred |
| 12 | Discord / Discord | Offline adapter contract; live integration deferred |
| 13 | AI / KI | Offline LLM contract; live model calls deferred |
| 14 | Flame / Flame | Bouncing demo and reflection tests |
| 15 | Animation/rendering / Animation/Rendering | Animated progress and Canvas; GPU profiling deferred |
| 16 | Security / Sicherheit | Loopback bind, input checks, secret exclusions; audit deferred |
| 17 | Performance / Leistung | Benchmark harness; measurements not run |
| 18 | Agents / Agenten | Role contracts and provider-neutral prompts; no external agent execution |
| 19 | CI/release / CI/Freigabe | Analysis, tests, web build and optional platform build workflows |
| 20 | Validation / Validierung | Evidence checklist; CI result required |

DE: Noch offen sind vollständige native Gerätevalidierung, persistente Daten, echte Provider-APIs, PWA-Offline-Funktion, umfangreiches Designsystem, zusätzliche Backend-Dienste, Sicherheitsprüfung, gemessene Leistung und Release. CI muss den konkreten Commit bestätigen.

## Wave 02 / Etappe 02
See [CI recovery evidence](WAVE-02.md). Baseline Dart and docs jobs passed; Flutter failed. Recovery is pending exact-SHA CI. / Dart- und Doku-Jobs bestanden, Flutter fehlgeschlagen. Reparatur wartet auf SHA-genaue CI-Abnahme.

## Wave 03 / Etappe 03
Wave 02: 9/9 main-CI jobs passed. Wave 03 adds Material API migration, separate native SQLite sync lab, dashboard PWA build assets and bilingual masterclass. See [Wave 03 evidence](WAVE-03.md). Browser and native device acceptance remain open. / Wave 03 erweitert Material, SQLite, PWA und Masterclass; Browser- und Geräteabnahme bleiben offen.

## Wave 04
[Dashboard persistence and conflict merge](WAVE-04.md). Native SQLite and browser IndexedDB source implemented; new CI pending. Device synchronization and durable browser outbox remain open.

## Current gate snapshot / Aktueller Stand (2026-12-17)
Wave 04 main CI 10/10 passed; browser IndexedDB reopening verified, native SQLite dashboard tests passed. This supersedes historical pending statements above, not the remaining device, full PWA offline or sync gates. See [Progress](PROGRESS.md), [Plan](PLAN.md), [Handoff](HANDOFF.md), [Handover](HANDOVER.md).
