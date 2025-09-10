import 'package:cattle_app/app/modules/register_screen/controllers/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';

class RegistrationView extends StatelessWidget {
  const RegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RegistrationController>();
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.08, // 8% of screen width
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Top spacing for smaller screens
                      SizedBox(height: screenHeight * 0.03),

                      // Logo and Branding Section
                      _buildLogoSection(context),
                      SizedBox(height: screenHeight * 0.04),

                      // Welcome Text Section
                      _buildWelcomeSection(),
                      SizedBox(height: screenHeight * 0.04),

                      // Registration Form Section (Only 3 fields)
                      _buildRegistrationForm(controller, context),
                      SizedBox(height: screenHeight * 0.02),

                      // Terms and Conditions
                      _buildTermsSection(controller),
                      SizedBox(height: screenHeight * 0.03),

                      // Register Button
                      _buildRegisterButton(controller),
                      SizedBox(height: screenHeight * 0.02),

                      // Divider with "OR"
                      _buildDividerSection(),
                      SizedBox(height: screenHeight * 0.02),

                      // Login Link
                      _buildLoginLink(controller),
                      
                      // Bottom spacing
                      SizedBox(height: screenHeight * 0.03),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLogoSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Column(
      children: [
        Image.asset('assets/logo/logo.png',
          fit: BoxFit.cover,
          width: screenWidth * 0.28, // Slightly smaller than login
        ),
        Text(
          'Smart Pashu',
          style: TextStyle(
            fontSize: 28,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Cattle Management System',
          style: TextStyle(
            fontSize: screenWidth * 0.032,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      children: [
        Text(
          'Create your account and start managing your herd with AI precision',
          style: TextStyle(
            fontSize: 15,
            color: AppColors.textSecondary,
            height: 1.4,
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // UPDATED: Only 3 fields as per API requirements
  Widget _buildRegistrationForm(RegistrationController controller, BuildContext context) {
    return Column(
      children: [
        // Full Name Field
        _buildTextField(
          controller: controller.nameController,
          labelText: 'Full Name',
          hintText: 'Enter your full name',
          prefixIcon: Icons.person_outline,
          keyboardType: TextInputType.name,
        ),
        const SizedBox(height: 18),

        // Email Field
        _buildTextField(
          controller: controller.emailControllerr,
          labelText: 'Email Address',
          hintText: 'Enter your email',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 18),

        // Password Field
        Obx(() => _buildTextField(
          controller: controller.passwordControllerr,
          labelText: 'Password',
          hintText: 'Create a strong password',
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          obscureText: !controller.isPasswordVisible.value,
          suffixIcon: IconButton(
            icon: Icon(
              controller.isPasswordVisible.value
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: AppColors.inputHint,
            ),
            onPressed: controller.togglePasswordVisibility,
          ),
        )),
        const SizedBox(height: 18),

        // Confirm Password Field
        Obx(() => _buildTextField(
          controller: controller.confirmPasswordController,
          labelText: 'Confirm Password',
          hintText: 'Re-enter your password',
          prefixIcon: Icons.lock_outline,
          isPassword: true,
          obscureText: !controller.isConfirmPasswordVisible.value,
          suffixIcon: IconButton(
            icon: Icon(
              controller.isConfirmPasswordVisible.value
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: AppColors.inputHint,
            ),
            onPressed: controller.toggleConfirmPasswordVisibility,
          ),
        )),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required IconData prefixIcon,
    bool isPassword = false,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: Container(
            padding: const EdgeInsets.all(12),
            child: Icon(prefixIcon, color: AppColors.primary, size: 22),
          ),
          suffixIcon: suffixIcon,
          labelStyle: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
          hintStyle: TextStyle(
            color: AppColors.inputHint,
            fontSize: 14,
          ),
          filled: true,
          fillColor: AppColors.card,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: AppColors.inputHint.withOpacity(0.3),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: AppColors.primary,
              width: 2,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildTermsSection(RegistrationController controller) {
    return Obx(() => Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.inputHint.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Transform.scale(
            scale: 0.9,
            child: Checkbox(
              value: controller.acceptTerms.value,
              onChanged: (value) => controller.toggleTermsAcceptance(),
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => controller.toggleTermsAcceptance(),
              child: RichText(
                text: TextSpan(
                  text: 'I agree to the ',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(
                        color: AppColors.link,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: AppColors.link,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildRegisterButton(RegistrationController controller) {
    return Obx(() => Container(
      height: 56,
      decoration: BoxDecoration(
        gradient: controller.isLoading.value
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.8),
                ],
              ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: controller.isLoading.value
            ? []
            : [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: controller.isLoading.value
              ? AppColors.inputHint
              : Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: controller.isLoading.value ? null : () {
          HapticFeedback.mediumImpact();
          controller.register();
        },
        child: controller.isLoading.value
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
      ),
    ));
  }

  Widget _buildDividerSection() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: AppColors.inputHint.withOpacity(0.3),
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OR',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: AppColors.inputHint.withOpacity(0.3),
            thickness: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildLoginLink(RegistrationController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account? ",
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              controller.navigateToLogin();
            },
            child: Text(
              "Login Here",
              style: TextStyle(
                color: AppColors.link,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

