import 'dart:io';

void main() {
  final program = File('./bin/Day 3/input.txt')
      .readAsLinesSync()
      .map((e) => e.split("").map((e) => e == "#").toList())
      .toList();

  first(program);
  second(program);
}

void first(List<List<bool>> input) {
  int count = 0;
  for (int rowStart = 0; rowStart < input.length; ++rowStart) {
    for (int colStart = 0; colStart < input[rowStart].length; ++colStart) {
      if (!input[rowStart][colStart]) continue;
      for (int rowEnd = rowStart + 1; rowEnd < input.length; ++rowEnd) {
        final colEnd = colStart + (rowEnd - rowStart);
        if (colEnd >= input[rowStart].length) continue;
        if (!input[rowEnd][colStart]) continue;
        if (!input[rowStart][colEnd]) continue;
        if (!input[rowEnd][colEnd]) continue;
        count += 1;
      }
    }
  }
  print(count);
}

void second(List<List<bool>> input) {
  int count = 0;
  final maxDist = input.length + input.first.length;
  for (int row = 0; row < input.length; ++row) {
    for (int col = 0; col < input.first.length; ++col) {
      for (int dist = 1; dist <= maxDist; ++dist) {
        for (int i = 1; i <= dist; ++i) {
          final j = dist - i;
          if (!(row + i >= 0 &&
              row + i < input.length &&
              col + j >= 0 &&
              col + j < input.first.length &&
              row + i + j >= 0 &&
              row + i + j < input.length &&
              col + j - i >= 0 &&
              col + j - i < input.first.length &&
              row + j >= 0 &&
              row + j < input.length &&
              col - i >= 0 &&
              col - i < input.first.length)) {
            continue;
          }
          if (input[row][col] &&
              input[row + i][col + j] &&
              input[row + i + j][col + j - i] &&
              input[row + j][col - i]) {
            count += 1;
          }
        }
      }
    }
  }
  print(count);
}
