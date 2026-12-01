import 'dart:io';

import '../common.dart';

extension on Iterable<int> {
  int get prod => reduce((a, b) => a * b);
}

void main() {
  final input = File('./bin/Day 1/input.txt').readAsLinesSync().map(int.parse).toList();

  first(input);
  second(input);
}

void first(List<int> input) {
  final counter = Counter.fromIterable(input);
  final value = counter.mostCommon.take(3).prod;
  print(value);
}

void second(List<int> input) {
  final counter = Counter.fromIterable(input);
  final value = counter.leastCommon.take(3).prod;
  print(value);

}
