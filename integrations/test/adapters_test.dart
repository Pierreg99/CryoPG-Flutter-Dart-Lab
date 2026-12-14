import 'package:cryo_integrations/adapters.dart';
import 'package:test/test.dart';
void main() {
  test('each provider is explicitly offline; invalid requests rejected', () async {
    for (final kind in IntegrationKind.values) {
      expect(await OfflineAdapter().send(IntegrationRequest(kind, ' hi ')),
        'offline:${kind.name}:2');
    }
    expect(() => IntegrationRequest(IntegrationKind.llm, ' '),
      throwsArgumentError);
  });
}
