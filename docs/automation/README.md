# Documentation Automation V2 / Dokumentationsautomation

[Home](../../README.md) | [Evidence registry](evidence.json) | [Project status](project-status.json) | [Dependency DAG](dependencies.md) | [Script index](script-index.md) | [SDK](../../tools/documentation_sdk.py) | [Regression tests](../../tools/test_documentation_sdk.py)

Input main revision: `6886e1456ed4bdff6f9045043d01633b54f8f325`. Existing history and phase ledger are retained. The registry records a selection of exact-SHA receipts, not an authenticated or exhaustive live CI feed. Phase counts and test/job counts are distinct. No deployment or phase promotion is implied. PR #5 succeeded (10/10 jobs). Its subsequent main run 49928507377 was still in progress at inspection; the primary receipt remains PR #5.

## Reproduce / Reproduzieren

From a trusted Git checkout with Python 3.10+ and Git:
```sh
python3 -m unittest discover -s tools -p 'test_documentation_sdk.py' -v
python3 tools/documentation_sdk.py generate
python3 tools/documentation_sdk.py check
```

Stage new source files before generation so the tracked-file index is complete. Review generated diffs, then commit input and outputs together. The check rejects stale outputs, cycles, unknown dependencies, malformed registry data, missing relative Markdown paths in the README and automation index, and malformed tracked SVG assets. Generated SVG additionally has a restricted element/attribute set. Link anchors, external reachability, visual contrast and GitHub rendering are not verified by this checker. Historical documentation remains authoritative for details. The SDK is portable source, no external dependencies; it makes no API requests, imports no remote code, and never merges or publishes. Six local fixture tests passed before integration; exact SDK blob parity and repository CI are separate gates.

DE: Nachweise mit exakter SHA pflegen, neu generieren und Diff prüfen. Keine Fortschrittsprozente aus CI-Jobs ableiten. Kein automatischer Merge, keine kostenpflichtigen API-Aufrufe, keine privaten Datenexporte. Der DAG beschreibt Abhängigkeiten, nicht laufende Aufgaben.

## Handoff / Handover
Maintainer reviews the evidence registry, regenerates outputs after tracked source changes, checks CI and renderer separately. On failure retain previous evidence, correct only demonstrated errors, revert the isolated patch if required. New repository CI and browser review remain pending at authoring.
