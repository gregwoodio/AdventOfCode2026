import 'package:test/test.dart';

import 'day02.dart';

void main() {
  group('day 02', () {
    test('part 1', () {
      var testCases = [
        ['obbvb', 16],
        ['roygbv', 11],
        ['vbgyor', 30],
        ['vvvvvv', 35],
      ];

      for (var testCase in testCases) {
        expect(part1(testCase.first as String), testCase.last as int);
      }
    });

    test('part 2', () {
      var testCases = [
        ['rybryb', 32],
        ['vrvbvg', 33],
        ['groovyyoyo', 55],
        ['roygbvroygbvroygbv', 103],
      ];

      for (var testCase in testCases) {
        expect(part2(testCase.first as String), testCase.last as int);
      }
    });
  });
}
