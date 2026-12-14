import 'package:cryo_flame_demo/motion.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reflection handles boundary, overshoot, and zero extent', () {
    expect(reflectedPosition(0, 100), 0);
    expect(reflectedPosition(125, 100), 75);
    expect(reflectedPosition(430, 100), 30);
    expect(reflectedPosition(-25, 100), 25);
    expect(reflectedPosition(10, 0), 0);
  });
}
