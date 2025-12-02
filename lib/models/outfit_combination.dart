class OutfitCombination {
  final String category;
  final String topColor;
  final List<String> matchingColors;
  final String? dupattaColor;
  final List<String>? alternativeShades;
  final String explanation;
  final DateTime savedAt;
  final String? imagePath;

  OutfitCombination({
    required this.category,
    required this.topColor,
    required this.matchingColors,
    this.dupattaColor,
    this.alternativeShades,
    required this.explanation,
    DateTime? savedAt,
    this.imagePath,
  }) : savedAt = savedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'topColor': topColor,
      'matchingColors': matchingColors,
      'dupattaColor': dupattaColor,
      'alternativeShades': alternativeShades,
      'explanation': explanation,
      'savedAt': savedAt.toIso8601String(),
      'imagePath': imagePath,
    };
  }

  factory OutfitCombination.fromJson(Map<String, dynamic> json) {
    return OutfitCombination(
      category: json['category'] as String,
      topColor: json['topColor'] as String,
      matchingColors: List<String>.from(json['matchingColors'] as List),
      dupattaColor: json['dupattaColor'] as String?,
      alternativeShades: json['alternativeShades'] != null
          ? List<String>.from(json['alternativeShades'] as List)
          : null,
      explanation: json['explanation'] as String,
      savedAt: DateTime.parse(json['savedAt'] as String),
      imagePath: json['imagePath'] as String?,
    );
  }
}
