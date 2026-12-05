import 'dart:io';

import 'package:collection/collection.dart';

void main() {
  final input = File('./input.txt').readAsStringSync().split(' ');
  first(input);
  second(input);
}

void first(List<String> input) {
  final memory = <int>{};
  rec(input, 0, 0, memory);
  print(memory.sum);
}

void rec(List<String> instructions, int level, int value, Set<int> memory) {
  memory.add(value);
  if (level == 3) {
    return;
  }
  for (final instruction in instructions) {
    rec(instructions, level + 1, process(value, instruction), memory);
  }
  return;
}

int process(int value, String instruction) {
  final stripped = instruction.substring(1, instruction.length - 1);
  if (stripped == "oct") {
    return int.parse(value.toRadixString(8));
  }
  if (stripped == 'bksp') {
    return value ~/ 10;
  }
  if (stripped.startsWith('/')) {
    return value ~/ int.parse(stripped.substring(1));
  }
  if (stripped.startsWith('*')) {
    return value * int.parse(stripped.substring(1));
  }
  if (stripped.contains('->')) {
    return int.parse(
      value.toString().replaceAll(
        stripped.substring(0, stripped.indexOf('-')),
        stripped.substring(stripped.indexOf('>') + 1),
      ),
    );
  }
  return value * 10 + int.parse(stripped);
}

void second(List<String> input) {
  final stack = <List<int>>[
    [0],
  ];
  final seen = {0};
  for (int i = 0; ; ++i) {
    stack.add([]);
    for (final value in stack[i]) {
      for (final instruction in input) {
        final processed = process(value, instruction);
        if (seen.contains(processed) || processed.toString().length > 4) {
          continue;
        }
        seen.add(processed);
        stack[i + 1].add(processed);
      }
    }
    if (stack[i + 1].isEmpty) break;
  }
  print(seen.sum);
}
