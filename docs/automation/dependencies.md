# Dependency DAG / Abhaengigkeiten

Planned gates, not an execution schedule.

```mermaid
flowchart TD
  n_docs["Generate and verify documentation"]
  n_evidence["Refresh exact SHA evidence"]
  n_native["Native device matrix"]
  n_outbox["Durable browser outbox"]
  n_pwa["Full PWA offline E2E"]
  n_release["Security and release review"]
  n_sync["Sync transport and conflict resolution"]
  n_evidence --> n_docs
  n_evidence --> n_native
  n_evidence --> n_outbox
  n_evidence --> n_pwa
  n_docs --> n_release
  n_native --> n_release
  n_pwa --> n_release
  n_sync --> n_release
  n_outbox --> n_sync
```
