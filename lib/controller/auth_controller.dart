import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // Controllers for text fields
  final defaultPasswordController = TextEditingController();
  final newpasswordController = TextEditingController();
  final confirmpasswordController = TextEditingController();

  // Observable values (will auto-update when text changes)
  final defaultPassword = ''.obs;
  final password = ''.obs;
  final confirmpassword = ''.obs;

  @override
  void onClose() {
    // dispose controllers
    defaultPasswordController.dispose();
    newpasswordController.dispose();
    confirmpasswordController.dispose();
    super.onClose();
  }
}
