import 'dart:io';

import 'package:collection/collection.dart';

void main() {
  final program = File('./bin/Day 2/input.txt')
      .readAsStringSync()
      .split("")
      .toList();

  first(program);
  second(program);
}

void first(List<String> input) {
  const waypoints = ["r", "o", "y", "g", "b", "v"];
  int steps = 0;
  int position = 0;
  for (final instruction in input) {
    do {
      steps++;
      position = (position + 1) % 6;
    } while (waypoints[position] != instruction);
  }
  print(steps);
}

void second(List<String> input) {
  const waypoints = ["r", "o", "y", "g", "b", "v"];
  final newProgram = input.sortedBy(
    (letter) => -((waypoints.indexOf(letter) - 1) % 6),
  );
  first(newProgram);
}
