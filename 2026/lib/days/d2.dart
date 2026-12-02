import '../day.dart';

class Day02 extends Day {
  const Day02(): super(2);

  final Map<String, int> distanceMap = const {
    'rr': 6,
    'ro': 1,
    'ry': 2,
    'rg': 3,
    'rb': 4,
    'rv': 5,

    'or': 5,
    'oo': 6,
    'oy': 1,
    'og': 2,
    'ob': 3,
    'ov': 4,

    'yr': 4,
    'yo': 5,
    'yy': 6,
    'yg': 1,
    'yb': 2,
    'yv': 3,

    'gr': 3,
    'go': 4,
    'gy': 5,
    'gg': 6,
    'gb': 1,
    'gv': 2,

    'br': 2,
    'bo': 3,
    'by': 4,
    'bg': 5,
    'bb': 6,
    'bv': 1,

    'vr': 1,
    'vo': 2,
    'vy': 3,
    'vg': 4,
    'vb': 5,
    'vv': 6,
  };

  @override
  int part1(String input) {
    int distance = 0;
    String last = 'r';
    for (int i=0; i<input.length; i++) {
      final curr = input[i];
      final key = last + curr;
      distance += distanceMap[key] ?? 0;
      last = curr;
    }
    return distance;
  }

  @override
  Object? part2(String input) {
    final rearrangedProgram = rearrange(input);
    return part1(rearrangedProgram);
  }

  final orderMap = const {
    'r': 'rvbgyo',
    'o': 'orvbgy',
    'y': 'yorybg',
    'g': 'gyorvb',
    'b': 'bgyorv',
    'v': 'vbgyor',
  };

  String rearrange(String program) {
    final freqMap = <String, int>{};
    for (int i=0; i<program.length; i++) {
      final color = program[i];
      freqMap[color] = (freqMap[color] ?? 0) + 1;
    }

    String newProgram = '';
    String last = 'r';
    for (int c=0; c<6; c++) {
      final order = orderMap[last] ?? '';
      for (int i=0; i<order.length; i++) {
        final curr = order[i];
        int freq = freqMap[curr] ?? 0;
        while (freq > 0) {
          newProgram += curr;
          freq -= 1;
          freqMap[curr] = freq;
        }
        last = newProgram[newProgram.length-1];
      }
    }
    return newProgram;
  }
}
