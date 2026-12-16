import 'package:cryo_core/cryo_core.dart';
import 'package:cryo_core/task_merge.dart';
import 'package:test/test.dart';

void main() {
  const base = LabTask(id: 'a', title: 'Base');
  test('independent edits combine without losing data', () {
    final result = mergeTask(base, base.toggle(), const LabTask(id: 'a', title: 'Remote'));
    expect(result.conflicts, isEmpty);
    expect(result.task!.done, isTrue);
    expect(result.task!.title, 'Remote');
  });
  test('divergent edits stop with explicit conflict', () {
    final result = mergeTask(base, const LabTask(id: 'a', title: 'Left'),
        const LabTask(id: 'a', title: 'Right'));
    expect(result.task, isNull);
    expect(result.conflicts, ['title']);
  });
  test('identical edits converge; mismatched identity rejected', () {
    expect(mergeTask(base, base.toggle(), base.toggle()).task!.done, isTrue);
    expect(() => mergeTask(base, base, const LabTask(id: 'b', title: 'B')),
      throwsArgumentError);
  });
}
