import 'dart:convert';
import 'package:http/http.dart' as http;
import '../api_config.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  factory ApiService() {
    return _instance;
  }

  ApiService._internal();

  // ==================== PRODUCTS ====================

  /// Get all products with optional filtering
  Future<Map<String, dynamic>> getProducts({
    String? category,
    String? search,
    int limit = 50,
    int offset = 0,
  }) async {
    try {
      String url =
          "${ApiConfig.baseUrl}/get_products.php?limit=$limit&offset=$offset";

      if (category != null && category.isNotEmpty) {
        url += "&category=$category";
      }
      if (search != null && search.isNotEmpty) {
        url += "&search=$search";
      }

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Failed to fetch products: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error fetching products: $e"};
    }
  }

  /// Get single product detail with reviews
  Future<Map<String, dynamic>> getProductDetail(int productId) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/get_product_detail.php?id=$productId"),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"status": "error", "message": "Product not found"};
      }
    } catch (e) {
      return {
        "status": "error",
        "message": "Error fetching product detail: $e",
      };
    }
  }

  // ==================== CART ====================

  /// Add product to cart
  Future<Map<String, dynamic>> addToCart({
    required int userId,
    required int productId,
    int quantity = 1,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/cart_add.php"),
        body: {
          "user_id": userId.toString(),
          "product_id": productId.toString(),
          "quantity": quantity.toString(),
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Failed to add to cart: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error adding to cart: $e"};
    }
  }

  /// Get user's cart
  Future<Map<String, dynamic>> getCart(int userId) async {
    try {
      final response = await http.get(
        Uri.parse("${ApiConfig.baseUrl}/cart_get.php?user_id=$userId"),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Failed to fetch cart: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error fetching cart: $e"};
    }
  }

  /// Update cart item quantity
  Future<Map<String, dynamic>> updateCart({
    required int userId,
    required int productId,
    required int quantity,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/cart_update.php"),
        body: {
          "user_id": userId.toString(),
          "product_id": productId.toString(),
          "quantity": quantity.toString(),
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Failed to update cart: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error updating cart: $e"};
    }
  }

  /// Remove product from cart
  Future<Map<String, dynamic>> removeFromCart({
    required int userId,
    required int productId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/cart_remove.php"),
        body: {
          "user_id": userId.toString(),
          "product_id": productId.toString(),
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Failed to remove from cart: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error removing from cart: $e"};
    }
  }

  // ==================== CHECKOUT & ORDERS ====================

  /// Create order from cart (checkout)
  Future<Map<String, dynamic>> checkout({
    required int userId,
    required String paymentMethod,
    String? shippingAddress,
    String? notes,
  }) async {
    try {
      final body = {
        "user_id": userId.toString(),
        "payment_method": paymentMethod,
      };

      if (shippingAddress != null && shippingAddress.isNotEmpty) {
        body["shipping_address"] = shippingAddress;
      }
      if (notes != null && notes.isNotEmpty) {
        body["notes"] = notes;
      }

      final response = await http.post(
        Uri.parse("${ApiConfig.baseUrl}/checkout.php"),
        body: body,
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Checkout failed: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error during checkout: $e"};
    }
  }

  /// Get user's order history
  Future<Map<String, dynamic>> getOrders({
    required int userId,
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(
          "${ApiConfig.baseUrl}/get_orders.php?user_id=$userId&limit=$limit&offset=$offset",
        ),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "error",
          "message": "Failed to fetch orders: ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"status": "error", "message": "Error fetching orders: $e"};
    }
  }
}
