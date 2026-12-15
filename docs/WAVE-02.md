# Wave 02 — CI recovery / CI-Reparatur

## Observed baseline / Beobachtete Ausgangslage
PR #1 was merged before green CI; this session did not perform that merge. Current base: `2c8b0f87703f9909da449daf050b7f1911dce2b9`. [PR CI](https://github.com/Pierreg99/CryoPG-Flutter-Dart-Lab/actions/runs/49391609794) and [main CI](https://github.com/Pierreg99/CryoPG-Flutter-Dart-Lab/actions/runs/49394799336) both completed with failure: six successful jobs (five Dart, one docs), three failed Flutter jobs. The PR job logs identify Material API deprecation diagnostics after Flutter 3.47 and a generated Flame default widget test referring to MyApp and missing material_ui. This is not a successful release.

DE: PR #1 wurde trotz roter CI bereits gemergt; dieser Auftrag hat den Merge nicht ausgeführt. Sechs Jobs erfolgreich, drei Flutter-Jobs fehlgeschlagen. Die PR-Logs zeigen Material-API-Deprecations und einen unerwünschten generierten Flame-Widget-Test.

## Patch / Änderung
- Pin Flutter 3.44.0, listed in the [official release notes](https://docs.flutter.dev/release/release-notes), as a temporary compatibility baseline; no analyzer suppression.
- Check in minimal web entry points, removing in-place Flutter generation from CI.
- Native scaffold generation happens in a temporary directory, copies only the selected host, and rejects overwrites. Three host-independent guard tests are added.
- PR CI and main CI only; concurrency cancellation and job timeouts bound redundant work.
- Preserve all existing Dart/Flutter tests and the web build gates.

DE: SDK vor dem API-Wechsel festgelegt, Web-Hosts eingecheckt, native Generierung isoliert und Überschreiben verweigert. Keine Analyseprüfung abgeschaltet. Keine Produktionsfreigabe.

## Federation handoff
Scope: phases 04, 07–09, 14, 19, 20 recovery. Roles are logical only, not invoked services. Budget: one patch and one follow-up CI inspection per session, zero authorized external API spend, no native manual workflows. Actual hosting charges UNKNOWN. Source policy repository and external agent transports NOT_CHECKED. Rollback: revert this PR if merged; never force-push main.

| Stage | Owner | Acceptance | Evidence status |
|---|---|---|---|
| Baseline | Astra / TEST-X | Exact SHA and failed jobs | PASS — links above |
| Repair | FLUTTER-X / RELEASE-X | Reviewable compatibility and scaffold patch | Source changes; runtime NOT_RUN at authoring |
| Validation | TEST-X | Python guards, Dart and Flutter analysis/tests, both web builds | NOT_RUN at authoring; inspect exact PR SHA |
| Release | Maintainer | Green CI, current API migration, lockfiles, action pins, native evidence | BLOCKED |

Next: verify exact SHA, then migrate to the current supported SDK/material API without suppressing diagnostics; address SQLite, offline PWA and real providers separately.
