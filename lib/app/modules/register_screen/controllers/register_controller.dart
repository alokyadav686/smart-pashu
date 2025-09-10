import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cattle_app/app/core/constants/app_colors.dart';
import 'package:cattle_app/app/modules/login_screen/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegistrationController extends GetxController {
  // Text Controllers - Only 3 required fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailControllerr = TextEditingController();
  final TextEditingController passwordControllerr = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // Observable variables
  RxBool isLoading = false.obs;
  RxBool isPasswordVisible = false.obs;
  RxBool isConfirmPasswordVisible = false.obs;
  RxBool acceptTerms = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  void toggleTermsAcceptance() {
    acceptTerms.value = !acceptTerms.value;
  }

  bool _validateForm() {
    if (nameController.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter your full name',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return false;
    }

    if (emailControllerr.text.trim().isEmpty || !GetUtils.isEmail(emailControllerr.text.trim())) {
      Get.snackbar(
        'Validation Error',
        'Please enter a valid email address',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return false;
    }

    if (passwordControllerr.text.length < 6) {
      Get.snackbar(
        'Validation Error',
        'Password must be at least 6 characters long',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return false;
    }

    if (passwordControllerr.text != confirmPasswordController.text) {
      Get.snackbar(
        'Validation Error',
        'Passwords do not match',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return false;
    }

    if (!acceptTerms.value) {
      Get.snackbar(
        'Validation Error',
        'Please accept the Terms of Service and Privacy Policy',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return false;
    }

    return true;
  }

  Future<void> register() async {
    if (!_validateForm()) return;

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('https://smart-pashu.vercel.app/api/auth/signup'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': nameController.text.trim(),
          'email': emailControllerr.text.trim(),
          'password': passwordControllerr.text,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Show success message
        Get.snackbar(
          'Success',
          'Account created successfully! Welcome to Smart Pashu!',
          backgroundColor: AppColors.success,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );

        // Clear form fields
        _clearForm();

        // Navigate to login screen
        Get.offAllNamed('/login');

      } else if (response.statusCode == 400) {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Registration failed. Please check your details.';
        
        Get.snackbar(
          'Registration Failed',
          errorMessage,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );

      } else if (response.statusCode == 409) {
        Get.snackbar(
          'Registration Failed',
          'Email already exists. Please use a different email address.',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );

      } else {
        Get.snackbar(
          'Registration Failed',
          'Server error. Please try again later.',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }

    } catch (e) {
      String errorMessage = 'Network error. Please check your internet connection.';
      
      if (e.toString().contains('SocketException')) {
        errorMessage = 'No internet connection. Please try again.';
      } else if (e.toString().contains('TimeoutException')) {
        errorMessage = 'Connection timeout. Please try again.';
      }
      
      Get.snackbar(
        'Connection Error',
        errorMessage,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      
      print('Registration error: $e');

    } finally {
      isLoading.value = false;
    }
  }

  void _clearForm() {
    nameController.clear();
    emailControllerr.clear();
    passwordControllerr.clear();
    confirmPasswordController.clear();
    acceptTerms.value = false;
  }

  void navigateToLogin() {
    Get.offAll(
      () => const LoginView(),
      transition: Transition.leftToRight,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailControllerr.dispose();
    passwordControllerr.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}

