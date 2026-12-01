import 'dart:io';

Future<void> main() async {
  final input = await File('Day01/day01_input.txt').readAsLines();
  print('Day 01');
  print('Part 1: ${part1(input)}');
  print('Part 2: ${part2(input)}');
}

int part1(List<String> input) {
  return multiplyTopThree(sortedCount(input).reversed.toList());
}

int part2(List<String> input) {
  return multiplyTopThree(sortedCount(input));
}

int multiplyTopThree(List<MapEntry<int, int>> list) {
  return list.take(3).map((entry) => entry.key).reduce((a, b) => a * b);
}

/// Counts the entries in the list, returns them in a list of MapEntry<id, count>
/// sorted ascending.
List<MapEntry<int, int>> sortedCount(List<String> input) {
  final Map<int, int> idCounts = {};

  for (var idStr in input) {
    var id = int.parse(idStr);

    if (idCounts.containsKey(id)) {
      idCounts[id] = idCounts[id]! + 1;
    } else {
      idCounts[id] = 1;
    }
  }

  var entries = idCounts.entries.toList();
  entries.sort((a, b) => a.value.compareTo(b.value));
  return entries;
}
