import '../day.dart';

class Day05 extends Day {
  const Day05(): super(5);

  List<String> parse(String input) {
    return input
      .trim()
      .split(' ')
      .map((e) => e.substring(1, e.length-1))
      .toList(growable: false);
  }

  int apply(String button, int num) {
    if (button == 'oct') {
      num = int.parse(num.toRadixString(8));
    } else if (button == 'bksp') {
      num = num ~/ 10;
    } else if (button.contains('*')) {
      final value = int.parse(button.substring(1));
      num = num * value;
    } else if (button.contains('/')) {
      final value = int.parse(button.substring(1));
      num = num ~/ value;
    } else if (button.contains('->')) {
      final [src, dst] = button.split('->');
      num = int.parse(num.toString().replaceAll(src, dst));
    } else {
      final value = int.parse(button);
      num = num * 10 + value;
    }
    return num;
  }

  @override
  int part1(String input) {
    final buttons = parse(input);
    final outputs = <int>{0};

    for (int press = 0; press < 3; press++) {
      final newlyFound = <int>{};

      for (final value in outputs) {
        for (final button in buttons) {
          final nxtValue = apply(button, value);
          newlyFound.add(nxtValue);
        }
      }

      outputs.addAll(newlyFound);
    }

    return outputs.reduce((a, b) => a + b);
  }

  @override
  Object? part2(String input) {
    final buttons = parse(input);
    final outputs = <int>{0};
    final queue = <int>[0];

    while (queue.isNotEmpty) {
      final currValue = queue.removeLast();

      for (final button in buttons) {
        final nxtValue = apply(button, currValue);

        if (nxtValue <= 9999 && !outputs.contains(nxtValue)) {
          outputs.add(nxtValue);
          queue.add(nxtValue);
        }
      }
    }

    return outputs.reduce((a, b) => a + b);
  }
}
