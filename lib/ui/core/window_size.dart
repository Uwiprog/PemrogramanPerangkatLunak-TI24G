import 'package:flutter/material.dart';

enum WindowSizeClass { compact, medium, expanded }

WindowSizeClass getWindowSizeClass(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) {
    return WindowSizeClass.compact;
  } else if (width < 840) {
    return WindowSizeClass.medium;
  } else {
    return WindowSizeClass.expanded;
  }
}

String formatRupiah(int amount) {
  final str = amount.toString();
  final buffer = StringBuffer();
  int count = 0;
  for (int i = str.length - 1; i >= 0; i--) {
    buffer.write(str[i]);
    count++;
    if (count % 3 == 0 && i != 0) {
      buffer.write('.');
    }
  }
  return 'Rp${buffer.toString().split('').reversed.join()}';
}