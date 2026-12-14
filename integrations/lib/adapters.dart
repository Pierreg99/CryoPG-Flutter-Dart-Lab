enum IntegrationKind { discord, firebase, supabase, llm }

/// Offline contract. Never store provider credentials in client apps.
final class IntegrationRequest {
  IntegrationRequest(this.kind, String message) : message = message.trim() {
    if (this.message.isEmpty || this.message.length > 2000) {
      throw ArgumentError('Message length must be 1..2000');
    }
  }
  final IntegrationKind kind;
  final String message;
}

abstract interface class IntegrationAdapter {
  Future<String> send(IntegrationRequest request);
}

/// Deterministic fake. No network, authentication or provider side effects.
final class OfflineAdapter implements IntegrationAdapter {
  @override
  Future<String> send(IntegrationRequest request) async =>
      'offline:${request.kind.name}:${request.message.length}';
}
