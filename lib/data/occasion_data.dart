import '../models/occasion.dart';

class OccasionData {
  static List<Occasion> getOccasions() {
    return [
      Occasion(
        id: 'formal',
        name: 'Formal',
        emoji: '👔',
        description: 'Professional and elegant dressing for formal events',
        recommendedStyles: [
          'Tailored Suits',
          'Blazers with Dress Pants',
          'Formal Shirts',
          'Dress Shoes',
        ],
        recommendedColors: [
          'Navy',
          'Black',
          'Charcoal',
          'White',
          'Beige',
        ],
        tips: [
          'Choose well-fitted garments for a polished look',
          'Stick to classic color combinations',
          'Accessorize with a tie or pocket square',
          'Ensure shoes match your belt',
        ],
        detailedRecommendations: {
          'men': {
            'outfits': [
              'Navy suit with white shirt and brown leather shoes',
              'Charcoal blazer with grey trousers and black oxfords',
              'Black tuxedo for evening formal events',
            ],
            'colors': ['Navy + White', 'Charcoal + Grey', 'Black + White'],
            'accessories': ['Leather belt', 'Tie', 'Pocket square', 'Watch'],
          },
          'women': {
            'outfits': [
              'Tailored blazer with pencil skirt',
              'Formal dress with blazer',
              'Trouser suit with heels',
            ],
            'colors': ['Navy + White', 'Black + Beige', 'Grey + White'],
            'accessories': ['Pearl necklace', 'Structured handbag', 'Pumps'],
          },
        },
      ),
      Occasion(
        id: 'festival',
        name: 'Festival',
        emoji: '👗',
        description: 'Vibrant and traditional outfits for festive celebrations',
        recommendedStyles: [
          'Traditional Kurta',
          'Saree',
          'Lehenga',
          'Anarkali Suits',
        ],
        recommendedColors: [
          'Red',
          'Maroon',
          'Gold',
          'Pink',
          'Orange',
        ],
        tips: [
          'Choose bright and vibrant colors',
          'Accessorize with traditional jewelry',
          'Opt for comfortable fabrics',
          'Match dupatta colors with outfit',
        ],
        detailedRecommendations: {
          'women': {
            'outfits': [
              'Red lehenga with golden border',
              'Maroon anarkali with pink dupatta',
              'Orange saree with red blouse',
            ],
            'colors': ['Red + Gold', 'Maroon + Pink', 'Orange + Red'],
            'accessories': ['Jhumkas', 'Bangles', 'Bindi', 'Traditional purse'],
          },
        },
      ),
      Occasion(
        id: 'vacation',
        name: 'Vacation',
        emoji: '🏖',
        description: 'Comfortable and stylish outfits for travel and holidays',
        recommendedStyles: [
          'Casual Dresses',
          'Comfortable Trousers',
          'Light Fabrics',
          'Layered Outfits',
        ],
        recommendedColors: [
          'Sky Blue',
          'White',
          'Beige',
          'Light Green',
          'Pastel Colors',
        ],
        tips: [
          'Choose breathable fabrics',
          'Pack versatile pieces',
          'Layer for changing weather',
          'Comfort is key for travel',
        ],
        detailedRecommendations: {
          'men': {
            'outfits': [
              'Light cotton shirts with chinos',
              'Polo shirts with shorts',
              'Linen trousers with t-shirts',
            ],
            'colors': [
              'Sky Blue + White',
              'Beige + White',
              'Light Green + Beige'
            ],
            'accessories': ['Sunglasses', 'Cap', 'Comfortable sneakers'],
          },
          'women': {
            'outfits': [
              'Maxi dresses in light colors',
              'Cotton kurtis with leggings',
              'Shorts with flowy tops',
            ],
            'colors': [
              'Sky Blue + White',
              'Pink + White',
              'Light Green + Beige'
            ],
            'accessories': ['Sun hat', 'Sunglasses', 'Comfortable sandals'],
          },
        },
      ),
      Occasion(
        id: 'kids_birthday',
        name: 'Kids Birthday',
        emoji: '👶',
        description:
            'Fun and colorful outfits for children\'s birthday parties',
        recommendedStyles: [
          'Party Dresses',
          'Colorful T-shirts',
          'Fun Prints',
          'Comfortable Pants',
        ],
        recommendedColors: [
          'Bright Pink',
          'Yellow',
          'Blue',
          'Red',
          'Rainbow Colors',
        ],
        tips: [
          'Choose comfortable and easy-to-wear outfits',
          'Bright colors are perfect for celebrations',
          'Avoid delicate fabrics that can get dirty',
          'Include fun accessories like party hats',
        ],
        detailedRecommendations: {
          'boys': {
            'outfits': [
              'Colorful t-shirt with jeans',
              'Party shirt with shorts',
              'Superhero themed outfits',
            ],
            'colors': ['Blue + Red', 'Yellow + Green', 'Red + White'],
            'accessories': ['Party hat', 'Fun socks', 'Comfortable sneakers'],
          },
          'girls': {
            'outfits': [
              'Princess dress in bright colors',
              'Tutu skirt with matching top',
              'Party dress with sparkles',
            ],
            'colors': ['Pink + Purple', 'Yellow + Orange', 'Red + Pink'],
            'accessories': ['Tiara', 'Glitter shoes', 'Party bag'],
          },
        },
      ),
      Occasion(
        id: 'office',
        name: 'Office',
        emoji: '💼',
        description: 'Professional and smart casual outfits for workplace',
        recommendedStyles: [
          'Business Casual',
          'Blazers',
          'Formal Trousers',
          'Professional Dresses',
        ],
        recommendedColors: [
          'Navy',
          'Grey',
          'Black',
          'White',
          'Beige',
        ],
        tips: [
          'Maintain a professional appearance',
          'Choose well-fitted clothes',
          'Keep colors subtle and professional',
          'Comfortable yet polished look',
        ],
        detailedRecommendations: {
          'men': {
            'outfits': [
              'Button-down shirt with chinos',
              'Blazer with dress pants',
              'Polo shirt with khakis',
            ],
            'colors': ['Navy + White', 'Grey + White', 'Beige + Navy'],
            'accessories': [
              'Leather belt',
              'Professional watch',
              'Dress shoes'
            ],
          },
          'women': {
            'outfits': [
              'Blazer with trousers',
              'Professional dress',
              'Shirt with pencil skirt',
            ],
            'colors': ['Navy + White', 'Grey + Black', 'Beige + Navy'],
            'accessories': [
              'Structured bag',
              'Professional heels',
              'Minimal jewelry'
            ],
          },
        },
      ),
    ];
  }

  static Occasion? getOccasionById(String id) {
    return getOccasions().firstWhere(
      (occasion) => occasion.id == id,
      orElse: () => getOccasions().first,
    );
  }
}

