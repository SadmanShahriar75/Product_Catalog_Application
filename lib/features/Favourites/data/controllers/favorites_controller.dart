import 'package:get/get.dart';
import 'package:productcatalogapp/core/services/favorites_service.dart';

class FavoritesController extends GetxController {
  final FavoritesService _favoritesService = FavoritesService();

  // Reactive list of favorite product IDs
  final RxList<int> favoriteIds = RxList<int>();

  @override
  void onInit() {
    super.onInit();
    _loadFavorites();
  }

  /// Load all favorites from SharedPreferences
  Future<void> _loadFavorites() async {
    final favorites = await _favoritesService.getFavorites();
    favoriteIds.assignAll(favorites);
  }

  /// Check if a product is favorite
  bool isFavorite(int productId) {
    return favoriteIds.contains(productId);
  }

  /// Toggle favorite status for a product
  Future<bool> toggleFavorite(int productId) async {
    final isFav = await _favoritesService.toggleFavorite(productId);
    if (isFav) {
      favoriteIds.add(productId);
    } else {
      favoriteIds.remove(productId);
    }
    return isFav;
  }

  /// Get list of favorite product IDs
  List<int> getFavoriteIds() {
    return favoriteIds.toList();
  }

  /// Clear all favorites
  Future<void> clearFavorites() async {
    await _favoritesService.clearFavorites();
    favoriteIds.clear();
  }

  /// Refresh favorites from storage
  Future<void> refreshFavorites() async {
    await _loadFavorites();
  }
}
