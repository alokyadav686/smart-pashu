import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cattle_app/app/core/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  // Existing properties
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  RxBool isLoading = false.obs;

  // New properties for enhanced functionality
  RxBool isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    // Basic email validation
    if (!GetUtils.isEmail(emailController.text.trim())) {
      Get.snackbar(
        'Error',
        'Please enter a valid email address',
        backgroundColor: AppColors.error,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    isLoading.value = true;
    
    try {
      final response = await http.post(
        Uri.parse('https://smart-pashu.vercel.app/api/auth/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text.trim(),
          'password': passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Save user data/token if provided in response
        await _saveUserData(data);
        
        Get.snackbar(
          'Success',
          'Login successful! Welcome to Smart Pashu',
          backgroundColor: AppColors.success,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        // Clear form fields
        emailController.clear();
        passwordController.clear();

        // Navigate to main application
        Get.offAllNamed('/navigator_bar');
        
      } else if (response.statusCode == 400) {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? 'Invalid email or password';
        
        Get.snackbar(
          'Login Failed',
          errorMessage,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      } else if (response.statusCode == 404) {
        Get.snackbar(
          'Login Failed',
          'User not found. Please check your email address.',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      } else {
        Get.snackbar(
          'Login Failed',
          'Server error. Please try again later.',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      // Handle network errors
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
      
      print('Login error: $e'); // For debugging
    } finally {
      isLoading.value = false;
    }
  }

  // Save user data locally
  Future<void> _saveUserData(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Save token if provided
    if (data['token'] != null) {
      await prefs.setString('auth_token', data['token']);
    }
    
    // Save user info if provided
    if (data['user'] != null) {
      await prefs.setString('user_data', jsonEncode(data['user']));
    }
    
    // Mark as logged in
    await prefs.setBool('is_logged_in', true);
  }

  // Check if user is already logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_logged_in') ?? false;
  }

  // Logout function
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed('/login');
  }

  void navigateToRegister() {
    Get.toNamed('/register');
  }

  @override
  void onInit() {
    super.onInit();
    // Check if already logged in on app start
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    if (await isLoggedIn()) {
      Get.offAllNamed('/navigator_bar');
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
