# Release evidence / Freigabenachweis
- Record exact commit SHA, SDK, dependency lockfiles for applications and CI run URLs. / Commit-SHA, SDK, App-Lockfiles und CI-URLs festhalten.
- Require green unit/widget tests, analysis, web build and target-specific builds before claiming support. / Grüne Tests, Analyse und zielsystemspezifische Builds verlangen.
- Check keyboard navigation, contrast, screen readers and reduced motion on devices. / Tastatur, Kontrast, Screenreader und reduzierte Bewegung auf Geräten prüfen.
- Review dependencies, licenses, secrets and third-party action SHA pins. / Abhängigkeiten, Lizenzen, Secrets und Action-SHA-Pins prüfen.
- Collect measured benchmark evidence; never infer performance from source alone. / Messdaten sammeln, nicht aus Quellcode ableiten.
- Roll back via PR revert; do not force-push main. / Rollback via PR-Revert; kein Force-Push auf main.

Initial source delivery: authored, not locally executed (SDK availability required). / Quellcode erstellt, nicht lokal ausgeführt. CI must establish runtime results. Stable channel and action tags are intentionally unpinned for this first lab; pin reviewed versions and commit resolved application lockfiles before a reproducible release.
