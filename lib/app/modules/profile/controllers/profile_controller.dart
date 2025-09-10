import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';

class ProfileController extends GetxController {
  RxString selectedLanguage = 'en'.obs;
  RxString userName = 'Loading...'.obs;
  RxString userEmail = 'Loading...'.obs;
  RxString userId = ''.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
    fetchUserProfile();
  }

  // Load saved language preference
  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('selected_language') ?? 'en';
    selectedLanguage.value = savedLanguage;
    Get.updateLocale(Locale(savedLanguage));
  }

  // Get bearer token from SharedPreferences
  Future<String?> _getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Fetch user profile from API using bearer token
  Future<void> fetchUserProfile() async {
    isLoading.value = true;
    
    try {
      final token = await _getAuthToken();
      
      if (token == null) {
        Get.snackbar(
          'Authentication Error',
          'Please login again to continue',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        Get.offAllNamed('/login');
        return;
      }

      print('Using token: $token'); // Debug print

      final response = await http.get(
        Uri.parse('https://smart-pashu.vercel.app/api/auth/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('Response status: ${response.statusCode}'); // Debug print
      print('Response body: ${response.body}'); // Debug print

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Extract user data from the nested structure
        if (data['user'] != null) {
          final userData = data['user'];
          userName.value = userData['name'] ?? 'Cattle Farmer';
          userEmail.value = userData['email'] ?? 'farmer@cattle.com';
          userId.value = userData['_id'] ?? '';
          
          // Save updated user data to SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('user_data', jsonEncode(userData));
          
        } else {
          // Fallback if structure is different
          userName.value = data['name'] ?? 'Cattle Farmer';
          userEmail.value = data['email'] ?? 'farmer@cattle.com';
        }
        
      } else if (response.statusCode == 401) {
        // Token expired or invalid
        Get.snackbar(
          'Session Expired',
          'Please login again',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        
        // Clear stored data and redirect to login
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
        Get.offAllNamed('/login');
        
      } else {
        Get.snackbar(
          'Error',
          'Failed to load profile data (Status: ${response.statusCode})',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        
        // Set fallback values
        userName.value = 'Cattle Farmer';
        userEmail.value = 'farmer@cattle.com';
      }
      
    } catch (e) {
      print('Profile fetch error: $e');
      
      String errorMessage = 'Network error. Please check your connection.';
      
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
      
      // Set fallback values on error
      userName.value = 'Cattle Farmer';
      userEmail.value = 'farmer@cattle.com';
      
    } finally {
      isLoading.value = false;
    }
  }

  void changeLanguage(String languageCode) {
    selectedLanguage.value = languageCode;
    Get.updateLocale(Locale(languageCode));

    // Save language preference locally
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString('selected_language', languageCode);
    });

    HapticFeedback.lightImpact();
    Get.snackbar(
      'Language Changed',
      languageCode == 'en'
          ? 'App language changed to English'
          : 'भाषा हिन्दी में बदल दी गई',
      backgroundColor: AppColors.primary,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  // Logout function
  Future<void> logout() async {
    Get.dialog(
      AlertDialog(
        title: Text('Logout', style: TextStyle(color: AppColors.textPrimary)),
        content: Text('Are you sure you want to logout?', style: TextStyle(color: AppColors.textSecondary)),
        backgroundColor: AppColors.card,
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              
              // Clear all stored data
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();
              
              Get.snackbar(
                'Logged Out',
                'You have been successfully logged out',
                backgroundColor: AppColors.primary,
                colorText: Colors.white,
              );
              
              Get.offAllNamed('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Logout', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
