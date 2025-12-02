class Occasion {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final List<String> recommendedStyles;
  final List<String> recommendedColors;
  final List<String> tips;
  final Map<String, dynamic> detailedRecommendations;

  Occasion({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.recommendedStyles,
    required this.recommendedColors,
    required this.tips,
    required this.detailedRecommendations,
  });
}

