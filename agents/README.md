# Astra agent fleet / Agentenflotte
These are role definitions, not running agents. / Rollendefinitionen, keine laufenden Agenten. Astra coordinates one accountable lead and at most two helpers. / Astra koordiniert einen Verantwortlichen und höchstens zwei Helfer.
| Role | Scope | Paths | Acceptance |
| --- | --- | --- | --- |
| DART-X | Pure Dart domain, CLI, serialization | packages/cryo_core, tools/cryo_cli | Unit tests and error cases |
| FLUTTER-X | Widget and state engineering | apps/dashboard | Widget tests, accessibility |
| OMEGA-UI | Themes and visual tokens | packages/cryo_design, assets | Contrast and visual review |
| NATIVE-X | Platform generation and builds | apps | Host-specific build receipts |
| CRYNEX | Threat model, secrets, supply chain | SECURITY.md, integrations | Negative tests and dependency audit |
| PERF-X | Measured performance | benchmarks | Repeatable baseline and samples |
| BACKEND-X | Local API and integration contracts | backend, integrations | HTTP and contract tests |
| TEST-X | Independent verification | all test directories | Observed pass/fail at SHA |
| RELEASE-X | CI, evidence and rollback | .github, docs/RELEASE.md | CI URLs, exact SHA, release gates |
Input: task, branch, constraints, baseline. Output: changed paths, tests, evidence, remaining risks. Stop on missing authority or stale HEAD. / Eingabe: Auftrag, Branch, Grenzen, Ausgangslage. Ausgabe: Pfade, Tests, Nachweise, Risiken. Bei fehlender Berechtigung oder veraltetem HEAD stoppen.
