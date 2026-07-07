import 'package:shared_preferences/shared_preferences.dart';

class FavoriteManager {

  // SAVE FAVORITE
  static Future<void> addFavorite(
      String imagePath) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(
              "favorites",
            ) ??
            [];

    if (!favorites.contains(
      imagePath,
    )) {

      favorites.add(imagePath);

      await prefs.setStringList(

        "favorites",

        favorites,
      );
    }
  }

  // REMOVE FAVORITE
  static Future<void> removeFavorite(
      String imagePath) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(
              "favorites",
            ) ??
            [];

    favorites.remove(imagePath);

    await prefs.setStringList(

      "favorites",

      favorites,
    );
  }

  // CHECK FAVORITE
  static Future<bool> isFavorite(
      String imagePath) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> favorites =
        prefs.getStringList(
              "favorites",
            ) ??
            [];

    return favorites.contains(
      imagePath,
    );
  }

  // GET ALL FAVORITES
  static Future<List<String>>
      getFavorites() async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getStringList(
          "favorites",
        ) ??
        [];
  }
}