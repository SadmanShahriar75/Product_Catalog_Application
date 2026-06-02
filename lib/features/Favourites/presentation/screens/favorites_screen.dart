import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:productcatalogapp/features/Favourites/data/controllers/favorites_controller.dart';
import 'package:productcatalogapp/features/Product Home/data/models/product_list_model.dart';
import 'package:productcatalogapp/features/Product Home/presentation/screens/product_details_screen.dart';
import 'package:productcatalogapp/features/Common/presentation/widgets/product_card.dart';
import 'package:productcatalogapp/app/urls.dart';
import 'package:productcatalogapp/core/services/network_caller.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesController _favoritesController = Get.put(FavoritesController());
  bool _productsLoading = false;
  final List<ProductModel> _allProducts = [];

  @override
  void initState() {
    super.initState();
    _fetchAllProducts();
  }

  Future<void> _fetchAllProducts() async {
    if (_productsLoading) return;

    _productsLoading = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.productListUrl,
    );

    if (response.isSuccess) {
      _allProducts.clear();
      final List data = response.responseData;
      for (final item in data) {
        _allProducts.add(ProductModel.fromJson(item));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Center(
            child: Text(
              response.errorMessage,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    _productsLoading = false;
    setState(() {});
  }

  List<ProductModel> _getFavoriteProducts() {
    final favoriteIds = _favoritesController.getFavoriteIds();
    return _allProducts
        .where((product) => favoriteIds.contains(product.id))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorites',
          style: TextStyle(
            fontSize: 22,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        final favoriteProducts = _getFavoriteProducts();

        if (_productsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (favoriteProducts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 64,
                  color: Colors.grey.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  'No favorite products yet',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Mark your favorite products to see them here',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _fetchAllProducts,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: favoriteProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Get.to(
                      () => ProductDetailsScreen(product: product),
                    );
                  },
                  child: ProductCard(
                    productId: product.id,
                    title: product.title,
                    price: product.price,
                    image: product.image,
                    description: product.description,
                    category: product.category,
                    rate: product.rate,
                    count: product.count,
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
