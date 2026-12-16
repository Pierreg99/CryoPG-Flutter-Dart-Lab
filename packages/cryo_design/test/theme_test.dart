import 'package:cryo_design/cryo_design.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('provides both accessible theme baselines', () {
    expect(CryoTheme.light().brightness, Brightness.light);
    expect(CryoTheme.dark().brightness, Brightness.dark);
    expect(CryoTheme.dark().useMaterial3, isTrue);
  });
}
