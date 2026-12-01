import 'dart:io';
import 'package:args/args.dart';
import 'package:y2026/registry.dart';

void main(List<String> arguments) {
  final parser = ArgParser()
    ..addOption(
      'input',
      abbr: 'i',
      help: 'Path to the puzzle input file (default: inputs/d<day>.txt).',
    )
    ..addOption(
      'part',
      abbr: 'p',
      allowed: ['1', '2', 'all'],
      defaultsTo: '1',
      help: 'Which part to run.',
    )
    ..addFlag(
      'help',
      abbr: 'h',
      negatable: false,
      help: 'Show usage information.',
    );

  late final ArgResults args;
  try {
    args = parser.parse(arguments);
  } on FormatException catch (e) {
    stderr.writeln('Error: ${e.message}\n');
    _printUsage(parser);
    exit(64);
  }

  if (args['help'] as bool || args.rest.isEmpty) {
    _printUsage(parser);
    exit(0);
  }

  final dayNumber = int.tryParse(args.rest.first);
  if (dayNumber == null) {
    stderr.writeln('Error: Day must be a valid integer (got "${args.rest.first}").');
    exit(64);
  }

  final day = days[dayNumber];
  if (day == null) {
    stderr.writeln('Error: Day $dayNumber is not registered in lib/registry.dart.');
    exit(1);
  }

  final inputPath = (args['input'] as String?) ?? 'inputs/d$dayNumber.txt';
  final file = File(inputPath);
  if (!file.existsSync()) {
    stderr.writeln('Error: Input file not found at "$inputPath".');
    exit(66);
  }

  final input = file.readAsStringSync();
  final part = args['part'] as String;

  print('=== Advent of Code 2026 - Day $dayNumber ===');
  if (part == '1' || part == 'all') {
    _runPart('Part 1', () => day.part1(input));
  }
  if (part == '2' || part == 'all') {
    _runPart('Part 2', () => day.part2(input));
  }
}

void _runPart(String label, Object? Function() solver) {
  final sw = Stopwatch()..start();
  final result = solver();
  sw.stop();

  final ms = (sw.elapsedMicroseconds / 1000).toStringAsFixed(2);
  print('$label: ${result ?? "Not implemented"} (${ms}ms)');
}

void _printUsage(ArgParser parser) {
  print('Usage: 2026 <day> [options]\n');
  print(parser.usage);
}