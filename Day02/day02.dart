import 'dart:io';
import 'dart:math' as math;

final waypoints = 'roygbv';

final indices = {
  'r': 0,
  'o': 1,
  'y': 2,
  'g': 3,
  'b': 4,
  'v': 5,
};

Future<void> main() async {
  final input = await File('Day02/day02_input.txt').readAsLines();
  print('Day 02');
  print('Part 1: ${part1(input.first)}');
  print('Part 2: ${part2(input.first)}');
}

int part1(String program) {
  var curr = 0;
  var steps = 0;

  for (var i = 0; i < program.length; i++) {
    var step = program[i];
    var next = indices[step];

    if (next == null) {
      throw ArgumentError('Could not find index of $step');
    }

    steps += distance(next, curr);
    curr = next;
  }

  return steps;
}

int part2(String program) {
  var curr = 0;
  var steps = 0;
  var input = program;

  for (var i = 0; i < input.length; i++) {
    var nextHighestIndex = findNextHighestIndex(input.substring(i), curr) + i;
    input = moveStepToPosition(input, nextHighestIndex, i);

    var step = input[i];
    var next = indices[step];

    if (next == null) {
      throw ArgumentError('Could not find index of $step');
    }

    steps += distance(next, curr);
    curr = next;
  }

  return steps;
}

int distance(int next, int curr) {
  if (next == curr) {
    return waypoints.length;
  } else if (next < curr) {
    return waypoints.length - curr + next;
  }
  return next - curr;
}

int findNextHighestIndex(String input, int curr) {
  var maxDistance = -1;
  var maxIndex = -1;

  for (var i = 0; i < input.length; i++) {
    var next = indices[input[i]]!;
    var d = distance(next, curr);

    if (d == waypoints.length) {
      return i;
    }

    if (d > maxDistance) {
      maxDistance = d;
      maxIndex = i;
    }
  }

  return maxIndex;
}

String moveStepToPosition(String input, int index, int pos) {
  if (index < 0 || index >= input.length || pos < 0 || pos >= input.length) {
    return input;
  }

  final chars = input.split('');
  final char = chars.removeAt(index);
  chars.insert(pos, char);

  return chars.join('');
}
