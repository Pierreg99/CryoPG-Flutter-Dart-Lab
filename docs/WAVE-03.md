# Wave 03 — Material, SQLite and PWA / Material, SQLite und PWA

## Verified baseline / Verifizierter Ausgangsstand
Repository renamed to Flutter-Dart-OM, stable ID 1496897038. PR #2 merged before this session; no merge performed here. Base: `c22a37a9de805d97b8177d392d0f67886114ab88`. [PR CI](https://github.com/Pierreg99/Flutter-Dart-OM/actions/runs/49427579478) and [main CI](https://github.com/Pierreg99/Flutter-Dart-OM/actions/runs/49431257308) succeeded. All nine main jobs passed (five Dart, three Flutter, one docs). No remaining Wave 02 CI failure observed. This does not certify new changes.

## Work package A — Flutter and web
Flutter 3.50.0 is a published stable release; use standalone material_ui 1.0.0 and direct dependencies in all importing packages per [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Preserve existing tests and strict analysis. Add PWA manifest, same-origin versioned service worker and deterministic post-build inventory; disable Flutter CDN resources for web build. The PWA is only a static shell/build cache; local application data persistence in the browser is not implemented. Browser installability, offline refresh, update transitions and actual engine resource requests require browser E2E.

## Work package B — Native SQLite
Use sqlite3 2.9.4 as explicit native shared-library baseline, not a claim of latest version. Task+outbox transaction, persistent FIFO, retry after restart, atomic receiver receipt and deduplication. No real network, no cross-device conflict resolution, no dashboard wiring, no authenticated server; no deletion protocol or encryption. Four new Dart regression tests and two Python inventory tests authored; runtime NOT_RUN when authored.

## Acceptance / Abnahme
| Gate | State at authoring |
| --- | --- |
| Historical baseline CI | PASS, links above |
| Material migration and both web builds | NOT_RUN; exact new SHA CI required |
| SQLite restart, replay, invalid input, concurrency | NOT_RUN; exact new SHA CI required |
| PWA inventory tests | NOT_RUN at authoring |
| Browser E2E and native devices | NOT_RUN |
| Lockfiles, dependency license/security audit, action SHA pins | OPEN |
| Production release | BLOCKED |

DE: Historische CI grün. Neue Änderungen sind Quellcode und noch nicht abgenommen. Zwei begrenzte Arbeitspakete; keine externen Agenten oder kostenpflichtigen Provider-Aufrufe, keine manuelle native CI-Auslösung und kein Merge. Rollback durch Verwerfen des Draft-PR oder Revert nach später genehmigtem Merge. Nächste Etappe: CI abnehmen, Dashboard-Datenspeicher mit plattformabhängigen Adaptern integrieren, Browser-E2E und echte Transport-/Konfliktstrategie.
