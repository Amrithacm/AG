import 'dart:io';
import 'dart:typed_data';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import '../data/colors.dart';

class ColorDetector {
  /// Extracts the dominant color from an image file
  static Future<Color?> extractDominantColor(File imageFile) async {
    try {
      final imageProvider = FileImage(imageFile);
      final paletteGenerator = await PaletteGenerator.fromImageProvider(
        imageProvider,
        maximumColorCount: 5,
      );

      // Get the dominant color
      final dominantColor = paletteGenerator.dominantColor?.color;
      return dominantColor;
    } catch (e) {
      debugPrint('Error extracting color: $e');
      return null;
    }
  }

  /// Extracts the dominant color from image bytes (for web support)
  static Future<Color?> extractDominantColorFromBytes(
      Uint8List imageBytes) async {
    try {
      final imageProvider = MemoryImage(imageBytes);
      final paletteGenerator = await PaletteGenerator.fromImageProvider(
        imageProvider,
        maximumColorCount: 5,
      );

      // Get the dominant color
      final dominantColor = paletteGenerator.dominantColor?.color;
      return dominantColor;
    } catch (e) {
      debugPrint('Error extracting color from bytes: $e');
      return null;
    }
  }

  /// Extracts multiple prominent colors from an image
  static Future<List<Color>> extractProminentColors(File imageFile) async {
    try {
      final imageProvider = FileImage(imageFile);
      final paletteGenerator = await PaletteGenerator.fromImageProvider(
        imageProvider,
        maximumColorCount: 5,
      );

      final colors = <Color>[];
      if (paletteGenerator.dominantColor != null) {
        colors.add(paletteGenerator.dominantColor!.color);
      }
      for (var color in paletteGenerator.paletteColors) {
        if (!colors.contains(color.color)) {
          colors.add(color.color);
        }
      }
      return colors;
    } catch (e) {
      debugPrint('Error extracting colors: $e');
      return [];
    }
  }

  /// Converts Color to hex string
  static String colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2).toUpperCase()}';
  }

  /// Converts RGB to LAB color space
  static List<double> rgbToLab(int r, int g, int b) {
    // Normalize RGB values to 0-1
    double rNorm = r / 255.0;
    double gNorm = g / 255.0;
    double bNorm = b / 255.0;

    // Convert to linear RGB
    rNorm = rNorm > 0.04045
        ? math.pow((rNorm + 0.055) / 1.055, 2.4).toDouble()
        : rNorm / 12.92;
    gNorm = gNorm > 0.04045
        ? math.pow((gNorm + 0.055) / 1.055, 2.4).toDouble()
        : gNorm / 12.92;
    bNorm = bNorm > 0.04045
        ? math.pow((bNorm + 0.055) / 1.055, 2.4).toDouble()
        : bNorm / 12.92;

    // Convert to XYZ
    double x = (rNorm * 0.4124 + gNorm * 0.3576 + bNorm * 0.1805) / 0.95047;
    double y = (rNorm * 0.2126 + gNorm * 0.7152 + bNorm * 0.0722) / 1.00000;
    double z = (rNorm * 0.0193 + gNorm * 0.1192 + bNorm * 0.9505) / 1.08883;

    // Convert to LAB
    x = x > 0.008856
        ? math.pow(x, 1.0 / 3.0).toDouble()
        : (7.787 * x + 16.0 / 116.0);
    y = y > 0.008856
        ? math.pow(y, 1.0 / 3.0).toDouble()
        : (7.787 * y + 16.0 / 116.0);
    z = z > 0.008856
        ? math.pow(z, 1.0 / 3.0).toDouble()
        : (7.787 * z + 16.0 / 116.0);

    double l = (116.0 * y) - 16.0;
    double a = 500.0 * (x - y);
    double bLab = 200.0 * (y - z);

    return [l, a, bLab];
  }

  /// Converts RGB to HSV
  static List<double> rgbToHsv(int r, int g, int b) {
    double rNorm = r / 255.0;
    double gNorm = g / 255.0;
    double bNorm = b / 255.0;

    double max = math.max(math.max(rNorm, gNorm), bNorm);
    double min = math.min(math.min(rNorm, gNorm), bNorm);
    double delta = max - min;

    double h = 0.0;
    if (delta != 0) {
      if (max == rNorm) {
        h = 60.0 * (((gNorm - bNorm) / delta) % 6.0);
      } else if (max == gNorm) {
        h = 60.0 * (((bNorm - rNorm) / delta) + 2.0);
      } else {
        h = 60.0 * (((rNorm - gNorm) / delta) + 4.0);
      }
    }

    double s = max == 0 ? 0 : delta / max;
    double v = max;

    return [h, s, v];
  }

  /// Calculates LAB color distance (Delta E)
  static double labDistance(List<double> lab1, List<double> lab2) {
    double dl = lab1[0] - lab2[0];
    double da = lab1[1] - lab2[1];
    double db = lab1[2] - lab2[2];
    return math.sqrt(dl * dl + da * da + db * db);
  }

  /// Calculates HSV color distance
  static double hsvDistance(List<double> hsv1, List<double> hsv2) {
    // Normalize hue difference (circular)
    double dh = (hsv1[0] - hsv2[0]).abs();
    if (dh > 180) dh = 360 - dh;
    double ds = hsv1[1] - hsv2[1];
    double dv = hsv1[2] - hsv2[2];

    // Weight hue more heavily for color matching
    return math.sqrt(dh * dh * 2 + ds * ds + dv * dv);
  }

  /// Gets the nearest color name from the palette using LAB and HSV distance
  static String getColorName(Color color) {
    final r = color.red;
    final g = color.green;
    final b = color.blue;

    final colorLab = rgbToLab(r, g, b);
    final colorHsv = rgbToHsv(r, g, b);

    String nearestColor = 'Grey';
    double minDistance = double.infinity;

    for (var colorName in AppColors.allColors) {
      final knownColor = AppColors.getColorFromName(colorName);
      if (knownColor != null) {
        final knownLab =
            rgbToLab(knownColor.red, knownColor.green, knownColor.blue);
        final knownHsv =
            rgbToHsv(knownColor.red, knownColor.green, knownColor.blue);

        // Use weighted combination of LAB and HSV distances
        final labDist = labDistance(colorLab, knownLab);
        final hsvDist = hsvDistance(colorHsv, knownHsv);
        final combinedDistance = labDist * 0.6 + hsvDist * 0.4;

        if (combinedDistance < minDistance) {
          minDistance = combinedDistance;
          nearestColor = colorName;
        }
      }
    }

    return nearestColor;
  }
}
