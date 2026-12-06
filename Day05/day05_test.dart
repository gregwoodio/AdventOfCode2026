import 'package:test/test.dart';

import 'day05.dart';

void main() {
  group('day 05', () {
    test('processInstruction', () {
      var testCases = [
        [
          '[3]',
          0,
          3,
        ],
        [
          '[3]',
          3,
          33,
        ],
        [
          '[*11]',
          0,
          0,
        ],
        [
          '[*11]',
          123,
          1353,
        ],
        [
          '[/7]',
          118,
          16,
        ],
        [
          '[/7]',
          16,
          2,
        ],
        [
          '[1->8]',
          101,
          808,
        ],
        [
          '[0->8]',
          0,
          8,
        ],
        [
          '[oct]',
          123,
          173,
        ],
        [
          '[oct]',
          173,
          255,
        ],
        [
          '[bksp]',
          26,
          2,
        ],
        [
          '[bksp]',
          2,
          0,
        ],
      ];

      for (var testCase in testCases) {
        var inst = testCase[0] as String;
        var input = testCase[1] as int;
        print('$inst $input');
        var output = processInstruction(inst, input);
        expect(output, testCase[2] as int);
      }
    });

    test('part 1', () {
      var input = '[9] [*9] [/2] [1->9] [oct] [bksp]';

      expect(part1(input), 4268);
    });

    test('part 2', () {
      var input = '[9] [*9] [/2] [1->9] [oct] [bksp]';

      expect(part2(input), 35332647);
    });
  });
}
