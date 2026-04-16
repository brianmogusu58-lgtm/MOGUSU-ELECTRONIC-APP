import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../configs/controllers/colors.dart';
import '../../configs/controllers/session_controller.dart';
import '../../configs/controllers/cart_controller.dart';
import '../../configs/controllers/order_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SessionController sessionController = Get.find<SessionController>();

    return Scaffold(
      backgroundColor: surfaceColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'My Profile',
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
          // Profile Header
          Container(
            width: double.infinity,
            color: primaryColor,
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: inverseTextColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: inverseTextColor, width: 3),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 60,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 12),
                Obx(
                  () => Text(
                    sessionController.isLoggedIn
                        ? (sessionController.getUser()['name'] ?? 'User Name')
                        : 'Guest User',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: inverseTextColor,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Obx(
                  () => Text(
                    sessionController.isLoggedIn
                        ? (sessionController.getUser()['email'] ??
                              'user@example.com')
                        : 'guest@example.com',
                    style: const TextStyle(
                      fontSize: 14,
                      color: inverseTextColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              children: [
                _ProfileMenuItem(
                  icon: Icons.location_on,
                  title: 'Addresses',
                  subtitle: 'Manage your delivery addresses',
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'Address management feature coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const Divider(height: 1),
                _ProfileMenuItem(
                  icon: Icons.payment,
                  title: 'Payment Methods',
                  subtitle: 'Manage your payment options',
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'Payment methods feature coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const Divider(height: 1),
                _ProfileMenuItem(
                  icon: Icons.receipt_long,
                  title: 'Order History',
                  subtitle: 'View your previous orders',
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'Order history feature coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const Divider(height: 1),
                _ProfileMenuItem(
                  icon: Icons.favorite,
                  title: 'Wishlist',
                  subtitle: 'Your saved items',
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'Wishlist feature coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const Divider(height: 1),
                _ProfileMenuItem(
                  icon: Icons.settings,
                  title: 'Settings',
                  subtitle: 'Account and app settings',
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'Settings feature coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                const Divider(height: 1),
                _ProfileMenuItem(
                  icon: Icons.help,
                  title: 'Help & Support',
                  subtitle: 'Get help with your account',
                  onTap: () {
                    Get.snackbar(
                      'Coming Soon',
                      'Help & Support feature coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
              ],
            ),
          ),

          // Logout Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _showLogoutDialog(context, sessionController);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: dangerColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Logout',
                  style: TextStyle(
                    color: inverseTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(
    BuildContext context,
    SessionController sessionController,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              final sessionController = Get.find<SessionController>();
              final cartController = Get.find<CartController>();
              final orderController = Get.find<OrderController>();

              // Clear all user data
              sessionController.clearUser();
              cartController.clearLocalCart();
              orderController.clearOrders();

              Get.offAllNamed('/login');
              Get.snackbar(
                'Logged Out',
                'You have been successfully logged out',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: successColor,
                colorText: inverseTextColor,
              );
            },
            child: const Text('Logout', style: TextStyle(color: dangerColor)),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: primaryColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: primaryColor, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }
}
