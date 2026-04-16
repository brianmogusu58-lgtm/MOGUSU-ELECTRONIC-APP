import 'package:get/get.dart';

class SessionController extends GetxController {
  final Rx<Map<String, dynamic>> user = Rx<Map<String, dynamic>>({});

  bool get isLoggedIn => user.value.isNotEmpty;

  void setUser(Map<String, dynamic> userData) {
    user.value = userData;
  }

  void clearUser() {
    user.value = {};
  }

  Map<String, dynamic> getUser() {
    return user.value;
  }
}
