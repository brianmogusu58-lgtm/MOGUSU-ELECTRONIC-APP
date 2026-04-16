import 'dart:convert';
import 'package:flutter_application_12/configs/api_config.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';

class SignupController extends GetxController {
  final RxnString errorMessage = RxnString();
  final RxBool isLoading = RxBool(false);

  Future<bool> signup({
    required String fullname,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      if (password != confirmPassword) {
        errorMessage.value = "Passwords do not match";
        return false;
      }

      isLoading.value = true;
      errorMessage.value = null;

      final response = await post(
        Uri.parse("${ApiConfig.baseUrl}/create.php"),
        headers: const {"Accept": "application/json"},
        body: {"Fullname": fullname, "email": email, "password": password},
      ).timeout(const Duration(seconds: 15));

      final rawBody = response.body.trim();
      if (rawBody.isEmpty) {
        errorMessage.value = "The server returned an empty response.";
        return false;
      }

      final data = jsonDecode(rawBody);
      if (data is! Map<String, dynamic>) {
        errorMessage.value = "Unexpected response from the signup API.";
        return false;
      }

      if (data["status"] == "success") {
        return true;
      } else {
        errorMessage.value = data["message"]?.toString() ?? "Signup failed";
        return false;
      }
    } catch (e) {
      errorMessage.value =
          "Could not connect to ${ApiConfig.baseUrl}. Check that Apache and MySQL are running.";
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
