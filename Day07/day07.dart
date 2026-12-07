import 'dart:io';

Future<void> main() async {
  final input = await File('Day07/day07_input.txt').readAsLines();
  print('Day 07');
  print('Part 1: ${part1(input)}');
}

class Point {
  final int x;
  final int y;

  Point(this.x, this.y);

  @override
  String toString() {
    return '$x,$y';
  }
}

final String shovel = 'SHOVEL';

String part1(List<String> input) {
  var keyedInstructions = {for (var line in input) line.split(' ').first: line};
  Map<String, Point> positions = {};

  List<String> queue = [shovel];

  while (queue.isNotEmpty) {
    final key = queue.first;

    if (positions.containsKey(key)) {
      // nothing to do
      queue = queue.sublist(1);
      continue;
    }

    final inst = keyedInstructions[key];
    if (inst == null) {
      throw ArgumentError('Missing instruction for $key');
    }

    var parts = inst.split(' ');

    if (inst.contains('is at')) {
      final point = parts.last.split(',');
      var x = int.parse(point.first);
      var y = int.parse(point.last);

      positions[key] = Point(x, y);
      queue = queue.sublist(1);
    } else if (inst.contains('from')) {
      var target = parts.last;

      if (!positions.containsKey(target)) {
        queue = [target, ...queue];
        continue;
      }

      var delta = parts[2].split(',');
      var deltaX = int.parse(delta.first);
      var deltaY = int.parse(delta.last);
      var targetPos = positions[target]!;
      positions[key] = Point(targetPos.x + deltaX, targetPos.y + deltaY);
      queue = queue.sublist(1);
    } else if (inst.contains('is between')) {
      var key1 = parts[3];
      var key2 = parts[5];

      var hasBoth = true;
      if (!positions.containsKey(key1)) {
        queue = [key1, ...queue];
        hasBoth = false;
      }
      if (!positions.containsKey(key2)) {
        queue = [key2, ...queue];
        hasBoth = false;
      }

      if (!hasBoth) {
        continue;
      }

      var point1 = positions[key1]!;
      var point2 = positions[key2]!;

      var x = (point1.x + point2.x) ~/ 2;
      var y = (point1.y + point2.y) ~/ 2;

      positions[key] = Point(x, y);
      queue = queue.sublist(1);
    }
  }

  if (!positions.containsKey(shovel)) {
    throw ArgumentError('Missing key $shovel');
  }

  return positions[shovel].toString();
}
