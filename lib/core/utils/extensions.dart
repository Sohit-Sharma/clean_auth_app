import 'package:flutter/material.dart';

extension ColorExtension on String {
  // Utility tool that translates "#FFFFFF" hex values to native Flutter Color instances
  Color toColor() {
    final hexString = replaceAll('#', '');
    return Color(int.parse('FF$hexString', radix: 16));
  }
}
