import 'package:flutter/material.dart';
import 'package:productcatalogapp/features/Product Home/data/models/product_list_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ProductModel> products = [
    ProductModel(
      id: 1,
      title: 'Classic Sneakers',
      price: 59.99,
      description: 'Comfortable everyday sneakers.',
      category: 'Footwear',
      image: 'https://via.placeholder.com/150',
      rate: 4.5,
      count: 120,
    ),
    ProductModel(
      id: 2,
      title: 'Leather Backpack',
      price: 89.75,
      description: 'Stylish leather backpack for work.',
      category: 'Bags',
      image: 'https://via.placeholder.com/150',
      rate: 4.7,
      count: 85,
    ),
    ProductModel(
      id: 3,
      title: 'Wireless Headphones',
      price: 129.99,
      description: 'Noise-cancelling over-ear headphones.',
      category: 'Electronics',
      image: 'https://via.placeholder.com/150',
      rate: 4.8,
      count: 230,
    ),
    ProductModel(
      id: 4,
      title: 'Smart Watch',
      price: 149.99,
      description: 'Track fitness and notifications.',
      category: 'Wearables',
      image: 'https://via.placeholder.com/150',
      rate: 4.4,
      count: 190,
    ),
    ProductModel(
      id: 5,
      title: 'Running Shorts',
      price: 24.50,
      description: 'Lightweight sporty shorts.',
      category: 'Apparel',
      image: 'https://via.placeholder.com/150',
      rate: 4.2,
      count: 72,
    ),
    ProductModel(
      id: 6,
      title: 'Travel Mug',
      price: 19.90,
      description: 'Insulated mug for hot drinks.',
      category: 'Accessories',
      image: 'https://via.placeholder.com/150',
      rate: 4.6,
      count: 143,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Catalog'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                      child: Image.network(
                        product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.image_not_supported),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 14,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              product.rate.toStringAsFixed(1),
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
