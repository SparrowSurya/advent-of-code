import '../day.dart';

class Day04 extends Day {
  const Day04(): super(4);

  List<String> parse(String input) {
    return input.split('\n')
      .map((s) => s.trim())
      .where((str) => str.isNotEmpty)
      .toList(growable: false);
  }

  bool matches(String candidate, String code) {
    final length = candidate.length;
    final repetition = (code.length / length).ceil();
    final overlap = List.generate(length, (i) {
      final item = <String>{};
       if (candidate[i] != '?') item.add(candidate[i]);
       return item;
    }, growable: false);

    for (int i=1; i<repetition; i++) {
      final start = i*length;
      final end = start+length > code.length ? code.length : start+length;
      final substr = code.substring(start, end);

      for (int i=0; i<substr.length; i++) {
        if (substr[i] != '?') {
          overlap[i].add(substr[i]);
        }
      }
    }

    for (int i=0; i<length; i++) {
      if (overlap[i].length > 1) {
        return false;
      }
    }

    return true;
  }

  @override
  int part1(String input) {
    final codes = parse(input);
    int total = 0;
    for (final code in codes) {
      for (int i=1; i<=code.length; i++) {
        final candidate = code.substring(0, i);
        if (matches(candidate, code)) {
          total += i;
          break;
        }
      }
    }
    return total;
  }

  @override
  Object? part2(String input) {
    final code = parse(input).join('');
    for (int i=1; i<=code.length; i++) {
      final candidate = code.substring(0, i);
      if (matches(candidate, code)) {
        return i;
      }
    }
    return code.length;
  }
}
