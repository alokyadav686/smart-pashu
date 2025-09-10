import 'package:cattle_app/app/core/constants/app_images.dart';
import 'package:cattle_app/app/core/constants/app_texts.dart';
import 'package:cattle_app/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();
  final currentPage = 0.obs;

  // Onboarding data for CattleApp
  final List<Map<String, String>> onboardingData = [
    {
      "title": AppTexts.onboardingText1,
      "subtitle": AppTexts.onboardingDesc1,
      "image": AppImages.onboarding1,
    },
    {
      "title": AppTexts.onboardingText2,
      "subtitle": AppTexts.onboardingDesc2,
      "image": AppImages.onboarding2,
    },
    {
      "title": AppTexts.onboardingText3,
      "subtitle": AppTexts.onboardingDesc3,
      "image": AppImages.onboarding3,
    },
    {
      "title": AppTexts.onboardingText4,
      "subtitle": AppTexts.onboardingDesc4,
      "image": AppImages.onboarding4,
    },
  ];

  // Update page index
  void onPageChanged(int index) {
    currentPage.value = index;
  }

  // Next page or finish
  void nextPage() {
    if (currentPage.value < onboardingData.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      finishOnboarding();
    }
  }

  // Skip button
  void skipOnboarding() {
    finishOnboarding();
  }

  // Navigate to Login / Home
  void finishOnboarding() {
    Get.offAllNamed(
      Routes.LOGIN,
    )?.then((_) => Get.delete<OnboardingController>());
  }
}
