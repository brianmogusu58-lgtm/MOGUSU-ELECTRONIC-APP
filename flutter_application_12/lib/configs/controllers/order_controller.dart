import 'package:get/get.dart';
import 'api_service.dart';
import 'session_controller.dart';

class OrderController extends GetxController {
  final ApiService apiService = ApiService();
  final SessionController sessionController = Get.find<SessionController>();

  final RxList<Map<String, dynamic>> orders = <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;
  final RxnString errorMessage = RxnString();

  int? get userId => sessionController.isLoggedIn
      ? int.tryParse(sessionController.getUser()['id']?.toString() ?? '')
      : null;

  @override
  void onInit() {
    super.onInit();
    // Load orders when controller initializes if user is logged in
    if (userId != null) {
      fetchOrders();
    }
  }

  /// Fetch user's order history
  Future<void> fetchOrders({int limit = 20, int offset = 0}) async {
    if (userId == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = null;

      final response = await apiService.getOrders(
        userId: userId!,
        limit: limit,
        offset: offset,
      );

      if (response['status'] == 'success') {
        final ordersList = response['data'] as List;
        orders.assignAll(ordersList.cast<Map<String, dynamic>>());
      } else {
        errorMessage.value = response['message'] ?? 'Failed to fetch orders';
      }
    } catch (e) {
      errorMessage.value = 'Error fetching orders: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Get order status label
  String getStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 'Pending';
      case 'confirmed':
        return 'Confirmed';
      case 'shipped':
        return 'Shipped';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  /// Get order status color (for UI)
  int getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 0xFFFFC107; // Amber
      case 'confirmed':
        return 0xFF2196F3; // Blue
      case 'shipped':
        return 0xFF9C27B0; // Purple
      case 'delivered':
        return 0xFF4CAF50; // Green
      case 'cancelled':
        return 0xFFF44336; // Red
      default:
        return 0xFF9E9E9E; // Grey
    }
  }

  /// Refresh orders list
  Future<void> refreshOrders() async {
    await fetchOrders();
  }

  /// Clear orders (useful on logout)
  void clearOrders() {
    orders.clear();
  }
}
