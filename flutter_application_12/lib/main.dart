import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'configs/controllers/routes.dart';
import 'configs/controllers/cart_controller.dart';
import 'configs/controllers/session_controller.dart';
import 'configs/controllers/order_controller.dart';

void main() {
  // Initialize controllers
  Get.put(SessionController());
  Get.put(CartController());
  Get.put(OrderController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Mogusu Electronics',
      debugShowCheckedModeBanner: false,
      initialRoute: '/signup',
      getPages: routes,
    );
  }
}
