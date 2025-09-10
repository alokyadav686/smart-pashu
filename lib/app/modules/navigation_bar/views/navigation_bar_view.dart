import 'package:cattle_app/app/modules/cattle_analytics/views/cattle_analytic_view.dart';
import 'package:cattle_app/app/modules/dashboard/views/dashboard_view.dart';
import 'package:cattle_app/app/modules/pashu-ai/views/pashu_view.dart';
import 'package:cattle_app/app/modules/navigation_bar/controllers/navigation_bar_controller.dart';
import 'package:cattle_app/app/modules/profile/views/profile_view.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:ui';

class NavigationBarView extends StatelessWidget {
  const NavigationBarView({super.key });

  @override
  Widget build(BuildContext context) {
    final NavigationBarController controller = Get.find<NavigationBarController>();

    return Obx(() => Scaffold(
          extendBody: true, // Allow body to extend behind bottom nav
          backgroundColor: AppColors.background,
          body: IndexedStack(
            index: controller.selectedIndex.value,
            children: const [
              DashboardView(),
              CattleAnalyticsView(),
              PashuView(),
              ProfileView(),
            ],
          ),
          bottomNavigationBar: _buildGlassmorphicBottomNav(controller),
        ));
  }

  Widget _buildGlassmorphicBottomNav(NavigationBarController controller) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 25),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            height: 75,
            decoration: BoxDecoration(
              color: AppColors.card.withOpacity(0.9),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(
                  icon: Icons.dashboard_rounded,
                  label: "Dashboard",
                  index: 0,
                  controller: controller,
                ),
                _buildNavItem(
                  icon: Icons.analytics_rounded,
                  label: "Analytics",
                  index: 1,
                  controller: controller,
                ),
                _buildNavItem(
                  icon: Icons.smart_toy_rounded,
                  label: "Pashu",
                  index: 2,
                  controller: controller,
                ),
                _buildNavItem(
                  icon: Icons.person_rounded,
                  label: "Profile",
                  index: 3,
                  controller: controller,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required NavigationBarController controller,
  }) {
    final isSelected = controller.selectedIndex.value == index;
    
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        controller.changeIndex(index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected 
            ? AppColors.primary.withOpacity(0.15)
            : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: isSelected 
            ? Border.all(
                color: AppColors.primary.withOpacity(0.3),
                width: 1,
              )
            : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.all(isSelected ? 6 : 4),
              decoration: BoxDecoration(
                color: isSelected 
                  ? AppColors.primary.withOpacity(0.2)
                  : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: isSelected ? 24 : 22,
                color: isSelected 
                  ? AppColors.primary 
                  : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                color: isSelected 
                  ? AppColors.primary 
                  : AppColors.textSecondary,
                fontSize: isSelected ? 12 : 11,
                fontWeight: isSelected 
                  ? FontWeight.bold 
                  : FontWeight.w500,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
