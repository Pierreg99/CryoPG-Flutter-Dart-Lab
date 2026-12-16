# Plan / Entwicklungsplan

[Home](../README.md) · [Roadmap](ROADMAP.md) · [Progress](PROGRESS.md) · [Plan](PLAN.md) · [Handoff](HANDOFF.md) · [Handover](HANDOVER.md)

| Priority | Phase | Work / Aufgabe | Acceptance / Abnahme |
|---|---|---|---|
| P0 | 09, 20 | PWA offline E2E | Real served build, offline reload, worker update; Browserbelege |
| P1 | 11 | Durable web outbox | Atomic task/event, restart and retry tests; keine verlorenen Ereignisse |
| P1 | 11, 10 | Sync transport & conflicts | Auth, idempotency, persisted conflict ledger, explicit resolution; keine stille Überschreibung |
| P2 | 07, 08 | Native device matrix | Actual supported Android/iOS/desktop build and device checks |
| P2 | 16, 19 | Release hardening | Lockfiles, dependency and license review, pinned actions |
| P3 | 12, 13, 17 | Providers & benchmarking | Explicit authorization for live integrations; measured results |

Dependencies: PWA verification before claiming offline support; durable outbox and conflict contract before remote transport; security before release. Max two development tasks, no paid calls or unchecked merges. / Maximal zwei Aufgaben, keine unautorisierten Kosten und keine ungeprüften Merges. This is a plan, not a scheduler.
