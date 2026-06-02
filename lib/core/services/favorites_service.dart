import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorites_product_ids';

  /// Get all favorite product IDs
  Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoriteStrings = prefs.getStringList(_favoritesKey) ?? [];
    return favoriteStrings.map((id) => int.parse(id)).toList();
  }

  /// Check if a product is favorite
  Future<bool> isFavorite(int productId) async {
    final favorites = await getFavorites();
    return favorites.contains(productId);
  }

  /// Add a product to favorites
  Future<void> addFavorite(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    if (!favorites.contains(productId)) {
      favorites.add(productId);
      await prefs.setStringList(
        _favoritesKey,
        favorites.map((id) => id.toString()).toList(),
      );
    }
  }

  /// Remove a product from favorites
  Future<void> removeFavorite(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    favorites.removeWhere((id) => id == productId);
    await prefs.setStringList(
      _favoritesKey,
      favorites.map((id) => id.toString()).toList(),
    );
  }

  /// Toggle favorite status
  Future<bool> toggleFavorite(int productId) async {
    final isFav = await isFavorite(productId);
    if (isFav) {
      await removeFavorite(productId);
      return false;
    } else {
      await addFavorite(productId);
      return true;
    }
  }

  /// Clear all favorites
  Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favoritesKey);
  }
}
