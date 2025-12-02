import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/outfit_combination.dart';

class PreferencesHelper {
  static const String _favouritesKey = 'favourite_outfits';

  static Future<void> saveFavourite(OutfitCombination outfit) async {
    final prefs = await SharedPreferences.getInstance();
    final favourites = await getFavourites();
    favourites.add(outfit);
    final jsonList = favourites.map((o) => o.toJson()).toList();
    await prefs.setString(_favouritesKey, jsonEncode(jsonList));
  }

  static Future<List<OutfitCombination>> getFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_favouritesKey);
    if (jsonString == null) return [];
    final jsonList = jsonDecode(jsonString) as List;
    return jsonList
        .map((json) => OutfitCombination.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  static Future<void> removeFavourite(OutfitCombination outfit) async {
    final prefs = await SharedPreferences.getInstance();
    final favourites = await getFavourites();
    favourites.removeWhere((o) =>
        o.category == outfit.category &&
        o.topColor == outfit.topColor &&
        o.savedAt == outfit.savedAt);
    final jsonList = favourites.map((o) => o.toJson()).toList();
    await prefs.setString(_favouritesKey, jsonEncode(jsonList));
  }

  static Future<bool> isFavourite(OutfitCombination outfit) async {
    final favourites = await getFavourites();
    return favourites.any((o) =>
        o.category == outfit.category &&
        o.topColor == outfit.topColor &&
        o.savedAt == outfit.savedAt);
  }
}

