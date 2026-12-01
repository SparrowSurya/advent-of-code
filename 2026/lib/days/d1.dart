import '../day.dart';

class Day01 extends Day {
  const Day01() : super(1);

  List<int> parse(String input) {
    return input.trim().split('\n').map((e) => int.parse(e)).toList(growable: false);
  }

  @override
  int part1(String input) {
    final nums = parse(input);
    final freq = <int, int>{};

    for (final num in nums) {
      final count = freq[num] ?? 0;
      freq[num] = count+1;
    }

    final entries = freq.entries.toList(growable: false);
    entries.sort((a, b) => b.value.compareTo(a.value));

    final answer = entries.sublist(0, 3).map((e) => e.key).reduce((a, b) => a*b);
    return answer;
  }

  @override
  Object? part2(String input) {
    final nums = parse(input);
    final freq = <int, int>{};

    for (final num in nums) {
      final count = freq[num] ?? 0;
      freq[num] = count+1;
    }

    final entries = freq.entries.toList(growable: false);
    entries.sort((a, b) => a.value.compareTo(b.value));

    final answer = entries.sublist(0, 3).map((e) => e.key).reduce((a, b) => a*b);
    return answer;
  }
}