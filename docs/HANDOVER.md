# Handover / Betrieb und Wartung

[Home](../README.md) · [Roadmap](ROADMAP.md) · [Progress](PROGRESS.md) · [Plan](PLAN.md) · [Handoff](HANDOFF.md) · [Handover](HANDOVER.md)

Maintenance owner: repository maintainer; personal assignment not confirmed. / Verantwortung: Repository-Maintainer, keine persönliche Zuweisung.

## Runbook / Betrieb
Use Flutter 3.50.0 in a trusted checkout; see [Quickstart](QUICKSTART.md).

```sh
cd apps/dashboard
flutter pub get
flutter analyze
flutter test
flutter test --platform chrome test/web/indexeddb_test.dart
flutter build web --no-web-resources-cdn
python3 ../../tools/prepare_pwa.py build/web
```

From root: `python3 tools/check_docs.py`, `python3 -m unittest discover -s tools -p 'test_*.py'`. Native SQLite uses application support storage; browser IndexedDB is origin-scoped. Do not clear storage without explicit approval and backup. / Speicher nicht ohne Freigabe und Sicherung löschen. No automatic network delivery.

## Recovery / Wiederherstellung
Check exact SHA, CI run and first error; preserve data and existing branches. Revert reviewed patch if necessary. Full PWA offline test, remote synchronization, conflict UI, device builds and dependency audit remain open. No release/SLA. / Keine Freigabe oder Betriebszusage. See [release gates](RELEASE.md).
