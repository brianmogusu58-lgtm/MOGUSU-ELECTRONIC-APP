import 'package:get/get.dart';
import '../../views/login.dart';
import '../../views/signup.dart';
import '../../views/home/home_screen.dart';

final List<GetPage> routes = [
  GetPage(name: '/login', page: () => const LoginScreen()),
  GetPage(name: '/signup', page: () => const SignupScreen()),
  GetPage(name: '/homescreen', page: () => const HomeScreen()),
];
