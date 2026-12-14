import 'dart:convert';
import 'dart:io';
import 'package:cryo_cli/stats.dart';
import 'package:cryo_core/cryo_core.dart';

Future<void> main(List<String> args) async {
  if (args.length > 1 || args.contains('--help')) {
    stdout.writeln('Usage: dart run bin/cryo.dart [tasks.json]');
    if (args.length > 1) exitCode = 64;
    return;
  }
  try {
    final payload = args.isEmpty ? sampleBoard().encode()
        : await File(args.single).readAsString();
    stdout.writeln(jsonEncode(stats(payload)));
  } on FormatException catch (_) {
    stderr.writeln('Invalid task JSON');
    exitCode = 65;
  } on ArgumentError catch (_) {
    stderr.writeln('Invalid task data');
    exitCode = 65;
  } on FileSystemException catch (_) {
    stderr.writeln('Unable to read input file');
    exitCode = 66;
  }
}
