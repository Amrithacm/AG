import 'package:flutter/material.dart';
import '../data/colors.dart';
import 'color_detector.dart';
import 'color_matching.dart';

class ColorMapper {
  /// Maps a detected color to the nearest known color in our palette using LAB/HSV distance
  static String mapToNearestColor(Color detectedColor, String category) {
    final availableColors = AppColors.getAvailableColors(category);
    if (availableColors.isEmpty) return 'Grey';

    final r = detectedColor.red;
    final g = detectedColor.green;
    final b = detectedColor.blue;

    final colorLab = ColorDetector.rgbToLab(r, g, b);
    final colorHsv = ColorDetector.rgbToHsv(r, g, b);

    String nearestColor = availableColors.first;
    double minDistance = double.infinity;

    for (var colorName in availableColors) {
      final knownColor = AppColors.getColorFromName(colorName);
      if (knownColor != null) {
        final knownLab = ColorDetector.rgbToLab(
            knownColor.red, knownColor.green, knownColor.blue);
        final knownHsv = ColorDetector.rgbToHsv(
            knownColor.red, knownColor.green, knownColor.blue);

        // Use weighted combination of LAB and HSV distances
        final labDist = ColorDetector.labDistance(colorLab, knownLab);
        final hsvDist = ColorDetector.hsvDistance(colorHsv, knownHsv);
        final combinedDistance = labDist * 0.6 + hsvDist * 0.4;

        if (combinedDistance < minDistance) {
          minDistance = combinedDistance;
          nearestColor = colorName;
        }
      }
    }

    return nearestColor;
  }

  /// Gets matching colors for a detected color
  static Map<String, dynamic>? getMatchingColorsForDetectedColor(
      Color detectedColor, String category) {
    final nearestColor = mapToNearestColor(detectedColor, category);
    return getMatchingColorsForColor(nearestColor, category);
  }

  /// Gets matching colors for a specific color name
  static Map<String, dynamic>? getMatchingColorsForColor(
      String colorName, String category) {
    final matches = ColorMatching.getMatchingColors(colorName);
    final explanation = ColorMatching.getExplanation(colorName);

    return {
      'matchingColors': matches,
      'explanation': explanation,
    };
  }
}
