import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import '../controllers/pashu_controller.dart';

class ChatInputArea extends StatelessWidget {
  final PashuController controller;

  const ChatInputArea({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.inputHint),
              ),
              child: IconButton(
                icon: const Icon(Icons.mic_rounded, color: AppColors.inputHint),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _showVoiceInputDialog(context);
                },
                tooltip: 'Voice Input',
              ),
            ),
            const SizedBox(width: 12),
            
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: controller.messageController,
                  style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: 'Ask about cattle, health, breeding...',
                    hintStyle: TextStyle(
                      color: AppColors.inputHint,
                      fontSize: 15,
                    ),
                    filled: true,
                    fillColor: AppColors.background,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, 
                      vertical: 14
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: AppColors.inputHint.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear_rounded, 
                        color: AppColors.inputHint),
                      onPressed: () {
                        controller.messageController.clear();
                        HapticFeedback.selectionClick();
                      },
                    ),
                  ),
                  onSubmitted: (_) {
                    HapticFeedback.lightImpact();
                    controller.sendMessage();
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            
            Obx(() => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: controller.isTyping.value || 
                  controller.messageController.text.trim().isEmpty
                  ? AppColors.inputHint
                  : AppColors.primary,
                borderRadius: BorderRadius.circular(24),
                boxShadow: controller.isTyping.value || 
                  controller.messageController.text.trim().isEmpty
                  ? []
                  : [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
              ),
              child: IconButton(
                onPressed: controller.isTyping.value || 
                  controller.messageController.text.trim().isEmpty
                  ? null
                  : () {
                      HapticFeedback.mediumImpact();
                      controller.sendMessage();
                    },
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: controller.isTyping.value
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(
                        Icons.send_rounded,
                        color: Colors.black,
                        size: 22,
                      ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  void _showVoiceInputDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Voice Input', 
          style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('Voice input feature coming soon!',
          style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('OK', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
