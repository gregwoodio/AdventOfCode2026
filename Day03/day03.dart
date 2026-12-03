import 'dart:io';

Future<void> main() async {
  final input = await File('Day03/day03_input.txt').readAsLines();
  print('Day 03');
  print('Part 1: ${part1(input)}');
}

int part1(List<String> input) {
  var board = makeBoard(input);
  var count = 0;

  // start from top left and find a tree
  for (var i = 0; i < board.length; i++) {
    for (var j = 0; j < board[i].length; j++) {
      if (!board[i][j]) {
        continue;
      }

      // continue searching right until another tree is found
      for (var k = j + 1; k < board[i].length; k++) {
        if (!board[i][k]) {
          continue;
        }

        var d = k - j;
        // If there are bottom corners of the square the same distance from
        // the top corners, increase the count.
        if (board.length > i + d && board[i + d][j] && board[i + d][k]) {
          count++;
        }
      }
    }
  }

  return count;
}

List<List<bool>> makeBoard(List<String> input) {
  var board = <List<bool>>[];
  for (var i = 0; i < input.length; i++) {
    var line = input[i];
    board.add(<bool>[]);

    for (var j = 0; j < line.length; j++) {
      if (line[j] == '#') {
        board[i].add(true);
      } else {
        board[i].add(false);
      }
    }
  }

  return board;
}
