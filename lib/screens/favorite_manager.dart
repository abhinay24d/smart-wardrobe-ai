class FavoriteManager {

  static final List<String>
      favoriteOutfits = [];

  // ADD FAVORITE
  static Future<void> addFavorite(
    String imagePath,
  ) async {

    if (!favoriteOutfits
        .contains(imagePath)) {

      favoriteOutfits.add(imagePath);
    }
  }

  // REMOVE FAVORITE
  static Future<void> removeFavorite(
    String imagePath,
  ) async {

    favoriteOutfits.remove(
      imagePath,
    );
  }

  // CHECK FAVORITE
  static Future<bool> isFavorite(
    String imagePath,
  ) async {

    return favoriteOutfits
        .contains(imagePath);
  }

  // GET FAVORITES
  static Future<List<String>>
      getFavorites() async {

    return favoriteOutfits;
  }
}