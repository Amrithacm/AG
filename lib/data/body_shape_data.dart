import '../models/body_shape.dart';

class BodyShapeData {
  static List<BodyShape> getBodyShapes() {
    return [
      BodyShape(
        id: 'pear',
        name: 'Pear',
        description: 'Narrower shoulders and bust with wider hips and thighs',
        bestDressStyles: [
          'A-line dresses',
          'Empire waist tops',
          'Wide-leg trousers',
          'Structured jackets',
        ],
        bestColorCombinations: [
          'Bright colors on top, darker on bottom',
          'Navy + White',
          'Black + Beige',
          'Maroon + Navy',
        ],
        dos: [
          'Wear tops with details on shoulders',
          'Choose A-line or flared skirts',
          'Opt for darker colors on bottom',
          'Use belts to define waist',
        ],
        donts: [
          'Avoid tight-fitting bottoms',
          'Don\'t wear light colors on bottom',
          'Avoid straight-cut dresses',
          'Don\'t skip structured tops',
        ],
        imageAsset: '',
      ),
      BodyShape(
        id: 'rectangle',
        name: 'Rectangle',
        description:
            'Straight figure with similar bust, waist, and hip measurements',
        bestDressStyles: [
          'Belted dresses',
          'Peplum tops',
          'Fitted jackets',
          'Wrap dresses',
        ],
        bestColorCombinations: [
          'Contrasting colors',
          'Navy + Beige',
          'Black + White',
          'Maroon + Gold',
        ],
        dos: [
          'Create curves with belts',
          'Wear peplum or ruffled tops',
          'Choose fitted waistlines',
          'Use color blocking',
        ],
        donts: [
          'Avoid boxy silhouettes',
          'Don\'t wear shapeless clothes',
          'Avoid straight-cut garments',
          'Don\'t skip waist definition',
        ],
        imageAsset: '',
      ),
      BodyShape(
        id: 'hourglass',
        name: 'Hourglass',
        description: 'Well-defined waist with balanced bust and hips',
        bestDressStyles: [
          'Fitted dresses',
          'Wrap styles',
          'Belted outfits',
          'Tailored pieces',
        ],
        bestColorCombinations: [
          'Monochromatic looks',
          'Navy + White',
          'Black + Red',
          'Maroon + Beige',
        ],
        dos: [
          'Emphasize your waist',
          'Wear fitted clothing',
          'Choose wrap dresses',
          'Use belts to highlight curves',
        ],
        donts: [
          'Avoid oversized clothing',
          'Don\'t hide your waist',
          'Avoid boxy shapes',
          'Don\'t wear shapeless garments',
        ],
        imageAsset: '',
      ),
      BodyShape(
        id: 'round',
        name: 'Round',
        description: 'Full bust and midsection with narrower hips',
        bestDressStyles: [
          'V-neck tops',
          'A-line dresses',
          'Empire waist',
          'Structured blazers',
        ],
        bestColorCombinations: [
          'Dark colors',
          'Navy + White',
          'Black + Grey',
          'Maroon + Navy',
        ],
        dos: [
          'Wear V-neck or scoop necklines',
          'Choose A-line silhouettes',
          'Opt for darker colors',
          'Use vertical lines',
        ],
        donts: [
          'Avoid high necklines',
          'Don\'t wear tight-fitting tops',
          'Avoid horizontal stripes',
          'Don\'t skip structure',
        ],
        imageAsset: '',
      ),
    ];
  }

  static BodyShape? getBodyShapeById(String id) {
    return getBodyShapes().firstWhere(
      (shape) => shape.id == id,
      orElse: () => getBodyShapes().first,
    );
  }
}

