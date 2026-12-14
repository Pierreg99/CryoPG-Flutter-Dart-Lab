import 'package:cryo_cli/stats.dart';
import 'package:test/test.dart';
void main() {
  test('reports empty and completed boards', () {
    expect(stats('[]'), {'total': 0, 'completed': 0, 'progress': 0.0});
    expect(stats('[{"id":"a","title":"A","done":true}]')['progress'], 1.0);
    expect(() => stats('{}'), throwsFormatException);
  });
}
