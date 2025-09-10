import 'package:cattle_app/app/core/constants/app_colors.dart';
import 'package:cattle_app/app/modules/pashu-ai/controllers/pashu_controller.dart';
import 'package:flutter/material.dart';

class DrawerHeader extends StatelessWidget {
  final PashuController controller;

  const DrawerHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60, // Very small height
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.8),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pashu AI',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.close_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
