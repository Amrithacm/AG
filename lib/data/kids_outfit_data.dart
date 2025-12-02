import '../models/kids_outfit.dart';

class KidsOutfitData {
  static List<KidsOutfit> getKidsOutfits() {
    return [
      KidsOutfit(
        id: 'birthday_3_5',
        ageGroup: '3-5 years',
        occasion: 'Kids Birthday',
        colorCombinations: [
          'Bright Pink + Purple',
          'Yellow + Orange',
          'Blue + Red',
          'Rainbow Colors',
        ],
        outfitSuggestions: [
          'Princess dress with sparkles',
          'Superhero themed t-shirt with shorts',
          'Colorful party dress',
          'Fun printed outfit',
        ],
        fabricSafetyTips: [
          'Choose soft, breathable cotton fabrics',
          'Avoid synthetic materials that can cause irritation',
          'Ensure all buttons and zippers are secure',
          'Check for loose threads or decorations',
        ],
        description:
            'Fun and colorful outfits perfect for birthday celebrations',
      ),
      KidsOutfit(
        id: 'school_6_10',
        ageGroup: '6-10 years',
        occasion: 'School Day',
        colorCombinations: [
          'Navy + White',
          'Grey + Blue',
          'Beige + Brown',
          'Black + White',
        ],
        outfitSuggestions: [
          'School uniform with comfortable shoes',
          'Polo shirt with shorts or skirt',
          'Button-down shirt with trousers',
          'School dress with cardigan',
        ],
        fabricSafetyTips: [
          'Choose durable, easy-to-wash fabrics',
          'Ensure clothes are comfortable for long school days',
          'Avoid delicate materials',
          'Check for proper fit to allow movement',
        ],
        description: 'Comfortable and practical outfits for school',
      ),
      KidsOutfit(
        id: 'travel_3_8',
        ageGroup: '3-8 years',
        occasion: 'Travel',
        colorCombinations: [
          'Light Blue + White',
          'Beige + Pastel Colors',
          'Grey + White',
          'Soft Pink + White',
        ],
        outfitSuggestions: [
          'Comfortable t-shirt with leggings',
          'Soft cotton dress',
          'Track pants with t-shirt',
          'Layered outfit for changing weather',
        ],
        fabricSafetyTips: [
          'Choose wrinkle-resistant fabrics',
          'Opt for easy-to-wash materials',
          'Ensure comfort for long journeys',
          'Pack extra layers for temperature changes',
        ],
        description: 'Comfortable travel-friendly outfits for kids',
      ),
    ];
  }

  static List<KidsOutfit> getOutfitsByAgeGroup(String ageGroup) {
    return getKidsOutfits()
        .where((outfit) => outfit.ageGroup == ageGroup)
        .toList();
  }

  static List<KidsOutfit> getOutfitsByOccasion(String occasion) {
    return getKidsOutfits()
        .where((outfit) => outfit.occasion == occasion)
        .toList();
  }
}

