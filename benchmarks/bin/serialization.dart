import 'dart:convert';
import 'package:cryo_core/cryo_core.dart';

void main() {
  const iterations = 10000;
  final board = sampleBoard();
  final payload = board.encode();
  for (var i = 0; i < 1000; i++) {
    TaskBoard.decode(payload).encode();
  }
  final timer = Stopwatch()..start();
  var checksum = 0;
  for (var i = 0; i < iterations; i++) {
    checksum += TaskBoard.decode(payload).encode().length;
  }
  timer.stop();
  print(jsonEncode({'iterations': iterations,
    'elapsed_us': timer.elapsedMicroseconds, 'checksum': checksum}));
}
