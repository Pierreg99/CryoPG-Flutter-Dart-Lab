import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_dashboard/main.dart';
import 'package:cryo_dashboard/storage/task_store.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

final class FakeStore implements DashboardStore {
  FakeStore({this.fail = false});
  final bool fail;
  final saved = <LabTask>[];
  @override
  String get label => 'test';
  @override
  Future<List<LabTask>> load() async => saved;
  @override
  Future<void> put(LabTask task) async {
    if (fail) throw StateError('write failed');
    saved.add(task);
  }
  @override
  void close() {}
}

void main() {
  testWidgets('write commits before board changes', (tester) async {
    final store = FakeStore();
    await tester.pumpWidget(CryoApp(store: store));
    await tester.tap(find.byKey(const ValueKey('ui')));
    await tester.pumpAndSettle();
    expect(store.saved.single.done, isTrue);
    expect(find.text('2 / 3 complete'), findsOneWidget);
  });
  testWidgets('failed persistence leaves board unchanged', (tester) async {
    final store = FakeStore(fail: true);
    await tester.pumpWidget(CryoApp(store: store));
    await tester.tap(find.byKey(const ValueKey('ui')));
    await tester.pumpAndSettle();
    expect(store.saved, isEmpty);
    expect(find.text('1 / 3 complete'), findsOneWidget);
    expect(find.text('Save failed; task unchanged. Retry.'), findsOneWidget);
  });
}
