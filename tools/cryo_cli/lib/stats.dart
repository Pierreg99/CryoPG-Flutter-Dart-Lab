import 'package:cryo_core/cryo_core.dart';

Map<String, Object> stats(String payload) {
  final board = TaskBoard.decode(payload);
  return {'total': board.tasks.length, 'completed': board.completed,
    'progress': board.progress};
}
