import 'dart:io';
import 'dart:math';

import 'package:collection/collection.dart';

void main() {
  final input = File('./input.txt')
      .readAsLinesSync()
      .map((row) => row.split(''))
      .toList();

  first(input);
  second(input);
}

void first(List<List<String>> barcodes) {
  print(barcodes.map(minInstructions).sum);
}

int minInstructions(List<String> barcode) {
  for (int size = 1; size <= barcode.length; ++size) {
    final parts = chunks(barcode, size);
    bool correct = true;
    for (int i = 0; i < size; ++i) {
      final elements =
          parts.where((part) => part.length > i).map((part) => part[i]).toSet()
            ..remove('?');
      if (elements.length > 1) {
        correct = false;
        break;
      }
    }
    if (correct) return size;
  }
  return barcode.length;
}

List<List<T>> chunks<T>(List<T> list, int length) {
  return [
    for (int i = 0; i < list.length; i += length)
      list.sublist(i, min(list.length, i + length)),
  ];
}

void second(List<List<String>> input) {
  final barcode = input.flattenedToList;
  print(minInstructions(barcode));
}
