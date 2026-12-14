# Integration contracts / Integrationsverträge
The offline adapter supports Discord, Firebase, Supabase and LLM request types, but is not a live implementation. / Der Offline-Adapter modelliert die Anbieter, verbindet sie aber nicht.

Next gates: server-side credentials, explicit consent, timeouts, rate limits, retries, provider-specific sandbox tests and privacy review. / Nächste Schritte: serverseitige Zugangsdaten, Einwilligung, Zeitlimits, Ratenlimits, Wiederholungslogik, Sandbox-Tests und Datenschutzprüfung.

Run `dart pub get && dart test` here. Never place service tokens in the Flutter client.
