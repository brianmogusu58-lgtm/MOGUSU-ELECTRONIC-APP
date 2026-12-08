import 'package:get/get.dart';
import '../../models/product.dart';
import 'api_service.dart';
import 'session_controller.dart';

class CartController extends GetxController {
  final ApiService apiService = ApiService();
  final SessionController sessionController = Get.find<SessionController>();

  final RxList<CartItem> cartItems = <CartItem>[].obs;
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString();

  int? get userId => sessionController.isLoggedIn
      ? int.tryParse(sessionController.getUser()['id']?.toString() ?? '')
      : null;

  double get totalPrice =>
      cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get subtotal => totalPrice;
  double get tax => (subtotal * 0.1);
  double get shipping => subtotal > 100 ? 0 : 10;
  double get total => subtotal + tax + shipping;

  int get cartCount => cartItems.length;
  int get totalQuantity =>
      cartItems.fold(0, (sum, item) => sum + item.quantity);

  @override
  void onInit() {
    super.onInit();
    // Load cart when controller initializes if user is logged in
    if (userId != null) {
      fetchCart();
    }
  }

  /// Fetch cart from database
  Future<void> fetchCart() async {
    if (userId == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = null;

      final response = await apiService.getCart(userId!);

      if (response['status'] == 'success') {
        final data = response['data'] as Map<String, dynamic>;
        final items = data['items'] as List;

        cartItems.clear();
        for (var item in items) {
          final productData = item['product'] as Map<String, dynamic>;
          final product = Product(
            id: productData['id'],
            name: productData['name'],
            description: productData['description'],
            price: double.parse(productData['price'].toString()),
            image: productData['image'],
            category: productData['category'],
            rating: double.tryParse(productData['rating'].toString()) ?? 0.0,
            reviewCount:
                int.tryParse(productData['reviewCount']?.toString() ?? '') ?? 0,
          );
          cartItems.add(CartItem(product: product, quantity: item['quantity']));
        }
        cartItems.refresh();
      } else {
        errorMessage.value = response['message'] ?? 'Failed to fetch cart';
      }
    } catch (e) {
      errorMessage.value = 'Error fetching cart: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Add product to cart (API + local)
  Future<bool> addToCart(Product product, {int quantity = 1}) async {
    if (userId == null) {
      errorMessage.value = 'User not logged in';
      return false;
    }

    try {
      isLoading.value = true;
      errorMessage.value = null;

      final response = await apiService.addToCart(
        userId: userId!,
        productId: product.id,
        quantity: quantity,
      );

      if (response['status'] == 'success') {
        // Update local cart
        final existingItem = cartItems.firstWhereOrNull(
          (item) => item.product.id == product.id,
        );

        if (existingItem != null) {
          existingItem.quantity += quantity;
        } else {
          cartItems.add(CartItem(product: product, quantity: quantity));
        }
        cartItems.refresh();
        return true;
      } else {
        errorMessage.value = response['message'] ?? 'Failed to add to cart';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error adding to cart: $e';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Remove product from cart (API + local)
  Future<bool> removeFromCart(int productId) async {
    if (userId == null) return false;

    try {
      isLoading.value = true;
      errorMessage.value = null;

      final response = await apiService.removeFromCart(
        userId: userId!,
        productId: productId,
      );

      if (response['status'] == 'success') {
        cartItems.removeWhere((item) => item.product.id == productId);
        return true;
      } else {
        errorMessage.value =
            response['message'] ?? 'Failed to remove from cart';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error removing from cart: $e';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update cart item quantity (API + local)
  Future<bool> updateQuantity(int productId, int quantity) async {
    if (userId == null) return false;

    try {
      isLoading.value = true;
      errorMessage.value = null;

      if (quantity <= 0) {
        return await removeFromCart(productId);
      }

      final response = await apiService.updateCart(
        userId: userId!,
        productId: productId,
        quantity: quantity,
      );

      if (response['status'] == 'success') {
        final item = cartItems.firstWhereOrNull(
          (item) => item.product.id == productId,
        );
        if (item != null) {
          item.quantity = quantity;
          cartItems.refresh();
        }
        return true;
      } else {
        errorMessage.value = response['message'] ?? 'Failed to update quantity';
        return false;
      }
    } catch (e) {
      errorMessage.value = 'Error updating quantity: $e';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Clear local cart only (not database)
  void clearLocalCart() {
    cartItems.clear();
  }

  /// Checkout and create order
  Future<Map<String, dynamic>?> checkout({
    required String paymentMethod,
    String? shippingAddress,
    String? notes,
  }) async {
    if (userId == null) {
      errorMessage.value = 'User not logged in';
      return null;
    }

    if (cartItems.isEmpty) {
      errorMessage.value = 'Cart is empty';
      return null;
    }

    try {
      isLoading.value = true;
      errorMessage.value = null;

      final response = await apiService.checkout(
        userId: userId!,
        paymentMethod: paymentMethod,
        shippingAddress: shippingAddress,
        notes: notes,
      );

      if (response['status'] == 'success') {
        // Clear cart on successful checkout
        clearLocalCart();
        return response;
      } else {
        errorMessage.value = response['message'] ?? 'Checkout failed';
        return null;
      }
    } catch (e) {
      errorMessage.value = 'Error during checkout: $e';
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Listener for session changes (reload cart if user logs in)
  void onSessionChange() {
    if (userId != null) {
      fetchCart();
    } else {
      clearLocalCart();
    }
  }
}
