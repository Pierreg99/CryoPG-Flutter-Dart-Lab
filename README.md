<p align="center"><img src="assets/banner.svg" alt="CryoPG Flutter and Dart Engineering Lab" width="100%"></p>

# CryoPG Flutter-Dart-OM

## Documentation Automation V2 / Dokumentationsautomation

[![Recorded CI evidence snapshot](assets/generated/progress.svg)](docs/automation/README.md)

[Automation SDK](docs/automation/README.md) · [Evidence Registry](docs/automation/evidence.json) · [Project Status JSON](docs/automation/project-status.json) · [Dependency DAG](docs/automation/dependencies.md) · [Generated Script Index](docs/automation/script-index.md)

**CRYO ULTRA FUSION · Cryopg.it · Cross-platform engineering**

[![CI](https://github.com/Pierreg99/Flutter-Dart-OM/actions/workflows/ci.yml/badge.svg)](https://github.com/Pierreg99/Flutter-Dart-OM/actions/workflows/ci.yml) ![Dart 3](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white) ![Flutter](https://img.shields.io/badge/Flutter-3.50.0-54C5F8?logo=flutter&logoColor=white)

[![Quickstart](assets/quickstart.svg)](docs/QUICKSTART.md) [![Architecture](assets/architecture.svg)](docs/ARCHITECTURE.md) [![Labs](assets/labs.svg)](labs/README.md) [![Agents](assets/agents.svg)](agents/README.md) [![Roadmap](assets/roadmap.svg)](docs/ROADMAP.md)

[![Storage and sync](assets/storage.svg)](docs/WAVE-04.md)

## ASTRA · Delivery cockpit / Projektzentrale

[![Open ROADMAP: 20 phases / Phasen](assets/cta-roadmap.svg)](docs/ROADMAP.md) [![Open PROGRESS: Evidence / Nachweise](assets/cta-progress.svg)](docs/PROGRESS.md) [![Open PLAN: Next gates / Etappen](assets/cta-plan.svg)](docs/PLAN.md)

[![Open HANDOFF: Engineering transfer](assets/cta-handoff.svg)](docs/HANDOFF.md) [![Open HANDOVER: Runbook / Betrieb](assets/cta-handover.svg)](docs/HANDOVER.md)

[ROADMAP](docs/ROADMAP.md) · [PROGRESS](docs/PROGRESS.md) · [PLAN](docs/PLAN.md) · [HANDOFF](docs/HANDOFF.md) · [HANDOVER](docs/HANDOVER.md)

[![Wave 04 main CI: 10 of 10 jobs passed](assets/delivery-status.svg)](docs/PROGRESS.md)

**Evidence snapshot / Nachweisstand:** main `8b71a34`, [CI 49871070093](https://github.com/Pierreg99/Flutter-Dart-OM/actions/runs/49871070093); 10/10 jobs passed, including SQLite and IndexedDB checks. New documentation CI pending. No phase-completion claim.

**English** · [Deutsch](docs/README.de.md)

A multi-package engineering laboratory for Flutter applications, Dart libraries, CLI tools, local REST services and experimental game development. This foundation is not a production release; runtime and platform claims depend on CI evidence.

| Component | Purpose |
| --- | --- |
| [Dashboard](apps/dashboard/) | Material 3, persistent storage adapters, animated progress |
| [Flame demo](apps/flame_demo/) | Minimal real-time rendering and bouncing sprite |
| [SQLite sync lab](packages/cryo_sqlite/) | Durable outbox and idempotent local receiver |
| [Core](packages/cryo_core/) | Typed task model, state, JSON and sync queue |
| [Design system](packages/cryo_design/) | Shared light/dark theme and spacing |
| [CLI](tools/cryo_cli/) | JSON task statistics |
| [Backend](backend/) | Loopback-only JSON REST server |
| [Integration lab](integrations/) | Validated adapter contracts and offline fake |
| [Benchmark](benchmarks/) | Reproducible serialization microbenchmark |
| [20-phase ledger](docs/ROADMAP.md) | Scope, status and acceptance gates |

## Start
Install Flutter 3.50.0 and run `flutter doctor`. From the repository root:

```sh
cd apps/dashboard
flutter pub get
flutter test
flutter run -d chrome
```

See [Quickstart](docs/QUICKSTART.md) for all targets and services. Do not commit credentials, signing keys, real user data or generated secrets. No live cloud accounts are required.

## Work with the lab
[Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [Agent contract](AGENTS.md) · [Evidence and release](docs/RELEASE.md) · [Wave 02 CI recovery](docs/WAVE-02.md) · [Wave 03](docs/WAVE-03.md) · [Masterclass EN](docs/MASTERCLASS.en.md) · [Masterclass DE](docs/MASTERCLASS.de.md) · [GitHub Actions](https://github.com/Pierreg99/Flutter-Dart-OM/actions)

No license has been selected by the owner; do not assume public visibility grants reuse rights.
