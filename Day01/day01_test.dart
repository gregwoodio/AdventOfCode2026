import 'package:test/test.dart';

import 'day01.dart';

void main() {
  group('day 01', () {
    final input = [
      '57',
      '57',
      '55',
      '57',
      '76',
      '78',
      '57',
      '45',
      '43',
      '78',
      '43',
      '76',
      '43',
      '78',
      '57',
      '45',
      '57',
      '76',
      '43',
      '43',
      '76 ',
    ];

    test('part 1', () {
      expect(part1(input), 186276);
    });

    test('part 2', () {
      expect(part2(input), 193050);
    });
  });
}
