import 'package:flutter/material.dart';

/// Full color palette with 21 colors
class AppColors {
  static const List<String> allColors = [
    'Red',
    'Maroon',
    'Pink',
    'Peach',
    'Orange',
    'Rust',
    'Yellow',
    'Mustard',
    'Olive',
    'Light Green',
    'Dark Green',
    'Teal',
    'Sky Blue',
    'Blue',
    'Navy',
    'Brown',
    'Beige',
    'Grey',
    'Charcoal',
    'Black',
    'White',
  ];

  /// Maps color names to Flutter Color objects
  static Color? getColorFromName(String colorName) {
    final colorMap = {
      'Red': const Color(0xFFDC143C),
      'Maroon': const Color(0xFF800000),
      'Pink': const Color(0xFFFFC0CB),
      'Peach': const Color(0xFFFFE5B4),
      'Orange': const Color(0xFFFF8C00),
      'Rust': const Color(0xFFB7410E),
      'Yellow': const Color(0xFFFFD700),
      'Mustard': const Color(0xFFFFDB58),
      'Olive': const Color(0xFF808000),
      'Light Green': const Color(0xFF90EE90),
      'Dark Green': const Color(0xFF006400),
      'Teal': const Color(0xFF008080),
      'Sky Blue': const Color(0xFF87CEEB),
      'Blue': const Color(0xFF0000FF),
      'Navy': const Color(0xFF001F3F),
      'Brown': const Color(0xFF8B4513),
      'Beige': const Color(0xFFF5F5DC),
      'Grey': const Color(0xFF808080),
      'Charcoal': const Color(0xFF36454F),
      'Black': Colors.black,
      'White': Colors.white,
    };

    return colorMap[colorName];
  }

  /// Gets all available colors for a category
  static List<String> getAvailableColors(String category) {
    return allColors;
  }
}

