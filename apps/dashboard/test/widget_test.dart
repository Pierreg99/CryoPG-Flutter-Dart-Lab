import 'package:cryo_dashboard/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('dashboard updates completion and theme', (tester) async {
    await tester.pumpWidget(const CryoApp());
    expect(find.text('1 / 3 complete'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ui')));
    await tester.pumpAndSettle();
    expect(find.text('2 / 3 complete'), findsOneWidget);
    await tester.tap(find.byTooltip('Toggle theme'));
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);
  });
}
