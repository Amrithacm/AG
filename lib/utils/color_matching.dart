/// Fashion color matching rules
class ColorMatching {
  /// Maps colors to their matching pant/dupatta colors based on fashion rules
  static final Map<String, List<String>> matchingColors = {
    'Orange': ['Navy', 'White', 'Beige', 'Black', 'Olive', 'Brown'],
    'Pink': ['White', 'Sky Blue', 'Grey', 'Black', 'Navy'],
    'Red': ['Black', 'White', 'Beige'],
    'Yellow': ['Navy', 'Black', 'Brown'],
    'Peach': ['White', 'Olive', 'Beige'],
    'Teal': ['Grey', 'Black', 'White'],
    'Olive': ['Black', 'White', 'Brown'],
    'Blue': ['Beige', 'White', 'Grey'],
    'Navy': ['White', 'Beige', 'Grey', 'Brown'],
    'Grey': ['Black', 'Navy', 'White', 'Charcoal'],
    'Brown': ['White', 'Blue', 'Beige'],
    'Maroon': ['Black', 'White', 'Beige', 'Navy'],
    'Rust': ['Black', 'White', 'Beige', 'Navy'],
    'Mustard': ['Navy', 'Black', 'Brown', 'White'],
    'Light Green': ['White', 'Beige', 'Grey', 'Navy'],
    'Dark Green': ['Beige', 'White', 'Brown', 'Navy'],
    'Sky Blue': ['White', 'Grey', 'Navy', 'Black'],
    'Charcoal': ['White', 'Beige', 'Grey', 'Navy'],
    'Black': [
      'White',
      'Beige',
      'Grey',
      'Navy',
      'Red',
      'Blue',
      'Pink',
      'Yellow',
      'Orange',
      'Light Green',
      'Sky Blue'
    ],
    'White': [
      'Black',
      'Navy',
      'Grey',
      'Charcoal',
      'Brown',
      'Blue',
      'Red',
      'Maroon',
      'Dark Green',
      'Teal'
    ],
  };

  /// Gets matching colors for a given color
  static List<String> getMatchingColors(String color) {
    return matchingColors[color] ?? ['White', 'Black', 'Grey'];
  }

  /// Gets explanation text for color matching
  static String getExplanation(String color) {
    final explanations = {
      'Orange':
          'Orange is vibrant and energetic. Navy creates a bold contrast, white offers freshness, beige adds warmth, and black provides sophistication.',
      'Pink':
          'Pink is soft and feminine. White creates a crisp look, sky blue adds a complementary touch, grey offers elegance, and black provides contrast.',
      'Red':
          'Red is bold and confident. Black creates a dramatic look, white offers balance, and beige provides a softer alternative.',
      'Yellow':
          'Yellow is bright and cheerful. Navy creates a strong contrast, black adds sophistication, and brown offers an earthy balance.',
      'Peach':
          'Peach is warm and soft. White creates a fresh look, olive adds natural harmony, and beige offers a monochromatic style.',
      'Teal':
          'Teal is sophisticated and modern. Grey creates an elegant combination, black adds depth, and white provides contrast.',
      'Olive':
          'Olive is earthy and versatile. Black creates a strong look, white offers balance, and brown provides a natural complement.',
      'Blue':
          'Blue is classic and versatile. Beige creates a refined look, white offers crispness, and grey provides sophistication.',
      'Navy':
          'Navy is timeless and elegant. White creates a nautical look, beige adds warmth, grey offers refinement, and brown provides an earthy touch.',
      'Grey':
          'Grey is sophisticated and neutral. Black creates a monochromatic look, navy adds depth, white offers contrast, and charcoal provides variation.',
      'Brown':
          'Brown is warm and earthy. White creates a crisp contrast, blue adds a complementary touch, and beige offers a monochromatic style.',
      'Maroon':
          'Maroon is rich and elegant. Black creates a sophisticated look, white offers contrast, beige adds warmth, and navy provides depth.',
      'Rust':
          'Rust is warm and earthy. Black creates a strong contrast, white offers balance, beige adds warmth, and navy provides sophistication.',
      'Mustard':
          'Mustard is bold and vibrant. Navy creates a strong contrast, black adds sophistication, brown offers warmth, and white provides balance.',
      'Light Green':
          'Light Green is fresh and vibrant. White creates a crisp look, beige adds warmth, grey offers elegance, and navy provides contrast.',
      'Dark Green':
          'Dark Green is rich and natural. Beige creates a refined look, white offers contrast, brown adds warmth, and navy provides depth.',
      'Sky Blue':
          'Sky Blue is fresh and calming. White creates a crisp look, grey offers sophistication, navy adds depth, and black provides contrast.',
      'Charcoal':
          'Charcoal is sophisticated and modern. White creates a strong contrast, beige adds warmth, grey offers variation, and navy provides depth.',
      'Black':
          'Black is classic and versatile. It pairs beautifully with all light colors, creating strong contrasts and elegant looks.',
      'White':
          'White is clean and timeless. It pairs beautifully with all dark colors, creating crisp contrasts and fresh looks.',
    };

    return explanations[color] ??
        'This color pairs well with neutral tones for a balanced look.';
  }
}

