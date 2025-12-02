import '../utils/color_matching.dart';
import 'colors.dart';

class ColorMatches {
  /// Legacy method - now uses new color matching system
  static Map<String, dynamic>? getMatchingColors(
      String category, String color) {
    final matches = ColorMatching.getMatchingColors(color);
    final explanation = ColorMatching.getExplanation(color);

    return {
      'matchingColors': matches,
      'explanation': explanation,
    };
  }

  /// Gets available colors from the new palette
  static List<String> getAvailableColors(String category) {
    return AppColors.getAvailableColors(category);
  }

  // Legacy data kept for reference but not used
  static final Map<String, Map<String, Map<String, dynamic>>> colorData = {
    'men': {
      'Blue': {
        'matchingColors': ['White', 'Black', 'Cream', 'Grey'],
        'explanation':
            'Blue is a versatile color that pairs beautifully with neutral tones. White creates a crisp, clean look, while black adds sophistication. Cream and grey offer softer, elegant alternatives.',
      },
      'Black': {
        'matchingColors': ['Blue Jeans', 'Grey', 'White'],
        'explanation':
            'Black is a classic color that works with almost everything. Blue jeans provide a casual contrast, grey offers a monochromatic look, and white creates a sharp, formal appearance.',
      },
      'White': {
        'matchingColors': ['Navy', 'Black', 'Khaki', 'Grey'],
        'explanation':
            'White shirts are timeless and pair well with darker bottoms. Navy and black create strong contrasts, while khaki and grey offer more subtle, refined combinations.',
      },
      'Grey': {
        'matchingColors': ['Black', 'Navy', 'White', 'Charcoal'],
        'explanation':
            'Grey is a sophisticated neutral that works well with both light and dark colors. It creates elegant, professional looks.',
      },
      'Navy': {
        'matchingColors': ['White', 'Khaki', 'Grey', 'Beige'],
        'explanation':
            'Navy is a versatile dark color that pairs excellently with lighter tones. White creates a nautical look, while khaki and beige offer earthy, casual combinations.',
      },
      'Brown': {
        'matchingColors': ['Beige', 'Cream', 'White', 'Olive'],
        'explanation':
            'Brown creates warm, earthy combinations. Pair with beige or cream for a monochromatic look, or white for contrast.',
      },
      'Green': {
        'matchingColors': ['Khaki', 'Beige', 'White', 'Navy'],
        'explanation':
            'Green shirts work well with neutral earth tones. Khaki and beige complement the natural feel, while white and navy provide clean contrasts.',
      },
    },
    'women': {
      'Pink': {
        'matchingColors': ['White', 'Cream', 'Off-white'],
        'dupattaColors': ['White', 'Cream', 'Light Pink'],
        'alternativeShades': ['Rose', 'Peach', 'Coral'],
        'explanation':
            'Pink kurtis create a soft, feminine look. White and cream pants provide elegant contrast, while matching dupattas complete the traditional ensemble.',
      },
      'Yellow': {
        'matchingColors': ['White', 'Blue', 'Brown'],
        'dupattaColors': ['White', 'Yellow', 'Orange'],
        'alternativeShades': ['Mustard', 'Lemon', 'Gold'],
        'explanation':
            'Yellow is vibrant and cheerful. White creates a fresh look, blue adds a complementary contrast, and brown offers an earthy balance.',
      },
      'Blue': {
        'matchingColors': ['White', 'Cream', 'Navy'],
        'dupattaColors': ['White', 'Blue', 'Silver'],
        'alternativeShades': ['Sky Blue', 'Navy', 'Teal'],
        'explanation':
            'Blue kurtis are versatile and elegant. Pair with white or cream for a classic look, or navy for a monochromatic style.',
      },
      'Red': {
        'matchingColors': ['White', 'Black', 'Cream'],
        'dupattaColors': ['Red', 'Gold', 'White'],
        'alternativeShades': ['Maroon', 'Crimson', 'Burgundy'],
        'explanation':
            'Red is bold and festive. White and cream pants balance the intensity, while black creates a dramatic contrast.',
      },
      'Green': {
        'matchingColors': ['White', 'Cream', 'Beige'],
        'dupattaColors': ['White', 'Green', 'Gold'],
        'alternativeShades': ['Mint', 'Olive', 'Emerald'],
        'explanation':
            'Green kurtis bring freshness to your wardrobe. White and cream pants enhance the natural, vibrant feel.',
      },
      'Purple': {
        'matchingColors': ['White', 'Cream', 'Lavender'],
        'dupattaColors': ['Purple', 'White', 'Silver'],
        'alternativeShades': ['Lavender', 'Violet', 'Plum'],
        'explanation':
            'Purple creates a royal, elegant look. Pair with white or cream for sophistication, or lavender for a monochromatic style.',
      },
      'Orange': {
        'matchingColors': ['White', 'Cream', 'Beige'],
        'dupattaColors': ['Orange', 'White', 'Yellow'],
        'alternativeShades': ['Peach', 'Coral', 'Tangerine'],
        'explanation':
            'Orange is warm and energetic. White and cream pants provide balance, while beige offers an earthy complement.',
      },
    },
    'kids_boys': {
      'Red': {
        'matchingColors': ['Denim Blue', 'Black', 'Grey'],
        'explanation':
            'Red T-shirts are bold and fun! Denim blue creates a classic look, black adds coolness, and grey offers a balanced style.',
      },
      'Green': {
        'matchingColors': ['Brown', 'Blue', 'Beige'],
        'explanation':
            'Green is fresh and energetic. Brown shorts add an earthy feel, blue creates a natural contrast, and beige offers a soft complement.',
      },
      'Blue': {
        'matchingColors': ['White', 'Khaki', 'Navy'],
        'explanation':
            'Blue T-shirts are versatile favorites. White shorts create a crisp look, khaki adds casual style, and navy offers a coordinated match.',
      },
      'Yellow': {
        'matchingColors': ['Navy', 'Black', 'Grey'],
        'explanation':
            'Yellow is bright and cheerful! Navy creates a strong contrast, black adds coolness, and grey provides balance.',
      },
      'Orange': {
        'matchingColors': ['Navy', 'Brown', 'Grey'],
        'explanation':
            'Orange is vibrant and fun. Navy shorts create a bold look, brown adds warmth, and grey offers a neutral balance.',
      },
      'Black': {
        'matchingColors': ['Red', 'Blue', 'Grey', 'White'],
        'explanation':
            'Black T-shirts are cool and versatile. Red shorts add energy, blue creates contrast, grey offers coordination, and white provides a clean look.',
      },
    },
    'kids_girls': {
      'Pink': {
        'matchingColors': ['White', 'Cream', 'Light Grey'],
        'explanation':
            'Pink is sweet and playful! White leggings create a fresh look, cream adds softness, and light grey offers a modern touch.',
      },
      'Purple': {
        'matchingColors': ['Black', 'White', 'Navy'],
        'explanation':
            'Purple is magical and fun! Black leggings add sophistication, white creates contrast, and navy offers a coordinated style.',
      },
      'Blue': {
        'matchingColors': ['White', 'Pink', 'Grey'],
        'explanation':
            'Blue tops are versatile and cute. White leggings create a crisp look, pink adds a playful touch, and grey offers balance.',
      },
      'Yellow': {
        'matchingColors': ['White', 'Navy', 'Pink'],
        'explanation':
            'Yellow is bright and cheerful! White leggings create a fresh look, navy adds contrast, and pink offers a sweet combination.',
      },
      'Red': {
        'matchingColors': ['White', 'Black', 'Navy'],
        'explanation':
            'Red is bold and fun! White leggings create a crisp contrast, black adds coolness, and navy offers a coordinated look.',
      },
      'Green': {
        'matchingColors': ['White', 'Pink', 'Beige'],
        'explanation':
            'Green is fresh and vibrant! White leggings create a clean look, pink adds a playful touch, and beige offers a soft complement.',
      },
    },
  };
}
