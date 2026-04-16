import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../configs/controllers/colors.dart';
import '../../configs/controllers/cart_controller.dart';
import '../../models/product.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Phones',
    'Laptops',
    'Headphones',
    'Tablets',
    'Accessories',
  ];

  final List<Product> allProducts = [
    Product(
      id: 1,
      name: 'iPhone 15 Pro',
      description: 'Latest Apple smartphone with A17 Pro chip',
      price: 999.99,
      image: 'assets/electronics.png',
      category: 'Phones',
      rating: 4.8,
      reviewCount: 245,
    ),
    Product(
      id: 2,
      name: 'Samsung Galaxy S24',
      description: 'Flagship Android phone with AI features',
      price: 899.99,
      image: 'assets/electronics.png',
      category: 'Phones',
      rating: 4.7,
      reviewCount: 312,
    ),
    Product(
      id: 3,
      name: 'MacBook Pro 16"',
      description: 'Powerful laptop for professionals',
      price: 2499.99,
      image: 'assets/electronics.png',
      category: 'Laptops',
      rating: 4.9,
      reviewCount: 189,
    ),
    Product(
      id: 4,
      name: 'Dell XPS 13',
      description: 'Compact and powerful ultrabook',
      price: 1299.99,
      image: 'assets/electronics.png',
      category: 'Laptops',
      rating: 4.6,
      reviewCount: 267,
    ),
    Product(
      id: 5,
      name: 'AirPods Pro Max',
      description: 'Premium wireless headphones',
      price: 549.99,
      image: 'assets/electronics.png',
      category: 'Headphones',
      rating: 4.7,
      reviewCount: 156,
    ),
    Product(
      id: 6,
      name: 'Sony WH-1000XM5',
      description: 'Noise-cancelling headphones',
      price: 399.99,
      image: 'assets/electronics.png',
      category: 'Headphones',
      rating: 4.8,
      reviewCount: 421,
    ),
    Product(
      id: 7,
      name: 'iPad Air',
      description: 'Versatile tablet for work and entertainment',
      price: 599.99,
      image: 'assets/electronics.png',
      category: 'Tablets',
      rating: 4.6,
      reviewCount: 203,
    ),
    Product(
      id: 8,
      name: 'Samsung Galaxy Tab S9',
      description: 'High-performance Android tablet',
      price: 799.99,
      image: 'assets/electronics.png',
      category: 'Tablets',
      rating: 4.5,
      reviewCount: 178,
    ),
    Product(
      id: 9,
      name: 'USB-C Cable Pack',
      description: 'Quality USB cables - 3 pack',
      price: 29.99,
      image: 'assets/electronics.png',
      category: 'Accessories',
      rating: 4.4,
      reviewCount: 89,
    ),
    Product(
      id: 10,
      name: 'Wireless Charger',
      description: 'Fast charging pad for all devices',
      price: 49.99,
      image: 'assets/electronics.png',
      category: 'Accessories',
      rating: 4.6,
      reviewCount: 267,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();

    final filteredProducts = _selectedCategory == 'All'
        ? allProducts
        : allProducts.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: surfaceColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'All Products',
          style: TextStyle(
            color: inverseTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    backgroundColor: Colors.grey[200],
                    selectedColor: primaryColor,
                    labelStyle: TextStyle(
                      color: isSelected ? inverseTextColor : Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // Products Grid
          Expanded(
            child: filteredProducts.isEmpty
                ? Center(
                    child: Text(
                      'No products found in $_selectedCategory',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return _ProductGridItem(
                        product: product,
                        onAddToCart: () => cartController.addToCart(product),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ProductGridItem extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;

  const _ProductGridItem({required this.product, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(12),
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: inverseTextColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                color: Colors.grey[200],
              ),
              child: Stack(
                children: [
                  Image.asset(
                    product.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star,
                            color: inverseTextColor,
                            size: 12,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            product.rating.toString(),
                            style: const TextStyle(
                              color: inverseTextColor,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Product Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${product.reviewCount} reviews',
                      style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                    ),
                    const Spacer(),
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Add to Cart Button
            Padding(
              padding: const EdgeInsets.all(8),
              child: SizedBox(
                width: double.infinity,
                height: 32,
                child: ElevatedButton(
                  onPressed: onAddToCart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'Add to Cart',
                    style: TextStyle(
                      color: inverseTextColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
