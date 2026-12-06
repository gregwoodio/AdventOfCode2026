import 'dart:io';

Future<void> main() async {
  final input = await File('Day05/day05_input.txt').readAsLines();
  print('Day 05');
  print('Part 1: ${part1(input.first)}');
  print('Part 2: ${part2(input.first)}');
}

int part1(String input) {
  var inst = input.split(' ');

  var results = Set<int>();
  final List<List<int>> combinations = [];

  // all combinations of instruction indices
  for (var a = 0; a < inst.length; a++) {
    for (var b = 0; b < inst.length; b++) {
      for (var c = 0; c < inst.length; c++) {
        combinations.add([a, b, c]);
      }
    }
  }

  for (var combo in combinations) {
    var value = 0;

    for (var i in combo) {
      value = processInstruction(inst[i], value);
    }

    results.add(value);
  }

  return results.reduce((a, b) => a + b);
}

class State {
  final int value;
  final String instruction;

  State(this.instruction, this.value);
}

int part2(String input) {
  final List<String> inst = input.split(' ');
  final Set<int> results = {0};
  List<State> queue = <State>[];

  var enqueueAllInstructions = (int value) {
    queue.addAll(inst.map((i) => State(i, value)));
  };

  enqueueAllInstructions(0);

  while (queue.isNotEmpty) {
    var state = queue.first;
    queue = queue.sublist(1);

    var value = processInstruction(state.instruction, state.value);

    if (value >= 10000) {
      // Only 4 digit numbers allowed
      continue;
    }

    if (results.contains(value)) {
      // Already seen
      continue;
    }

    results.add(value);
    enqueueAllInstructions(value);
  }

  return results.reduce((a, b) => a + b);
}

int processInstruction(String inst, int input) {
  if (inst.contains('*')) {
    var n = int.parse(inst.substring(inst.indexOf('*') + 1, inst.length - 1));
    return input * n;
  }
  if (inst.contains('/')) {
    var denom =
        int.parse(inst.substring(inst.indexOf('/') + 1, inst.length - 1));
    return input ~/ denom;
  }
  if (inst.contains('->')) {
    var parts = inst.split('->');
    var first = parts.first.substring(1);
    var last = parts.last.substring(0, parts.last.length - 1);

    return int.parse(input.toString().replaceAll(first, last));
  }
  if (inst == '[oct]') {
    return int.parse(input.toRadixString(8));
  }
  if (inst == '[bksp]') {
    return input ~/ 10;
  }

  // last is numbers
  var n = int.parse(inst.substring(1, inst.length - 1));
  return input * 10 + n;
}
