import 'package:cattle_app/app/modules/pashu-ai/controllers/pashu_controller.dart';
import 'package:cattle_app/app/modules/pashu-ai/widgets/chat_drawer.dart';
import 'package:cattle_app/app/modules/pashu-ai/widgets/chat_input_area.dart';
import 'package:cattle_app/app/modules/pashu-ai/widgets/chat_message_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';

class PashuView extends StatelessWidget {
  const PashuView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PashuController());

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          title: Column(
            children: [
              const Text(
                'Pashu AI',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Obx(() => controller.isTyping.value
                ? Text(
                    'Typing...',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                : Text(
                    'Your Cattle Expert',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
              ),
            ],
          ),
          centerTitle: true,
          leading: Builder(
            builder: (context) => Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
          ),
          actions: [
            Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.add_rounded, color: AppColors.primary),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  controller.startNewChat();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('New chat started!'),
                      backgroundColor: AppColors.primary,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                tooltip: 'New Chat',
              ),
            ),
          ],
        ),
        drawer: ChatDrawer(controller: controller),
        body: Column(
          children: [
            Expanded(
              child: ChatMessageArea(controller: controller),
            ),
            ChatInputArea(controller: controller),
          ],
        ),
      ),
    );
  }
}
