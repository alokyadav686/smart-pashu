import 'package:cattle_app/app/modules/pashu-ai/widgets/chat_bubble.dart';
import 'package:cattle_app/app/modules/pashu-ai/widgets/chat_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import '../controllers/pashu_controller.dart';
import 'typing_indicator.dart';

class ChatMessageArea extends StatelessWidget {
  final PashuController controller;

  const ChatMessageArea({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          Obx(() => Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${controller.currentMessages.length} messages',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (controller.currentMessages.length > 1)
                  GestureDetector(
                    onTap: () => _showClearChatDialog(context, controller),
                    child: Row(
                      children: [
                        Icon(Icons.clear_all_rounded, 
                          color: AppColors.inputHint, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          'Clear',
                          style: TextStyle(
                            color: AppColors.inputHint,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          )),
          
          Expanded(
            child: Obx(() => controller.currentMessages.isEmpty
              ? ChatEmptyState(controller: controller)
              : ListView.builder(
                  controller: controller.scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  reverse: true,
                  itemCount: controller.currentMessages.length + 
                    (controller.isTyping.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == 0 && controller.isTyping.value) {
                      return const ChatTypingIndicator();
                    }
                    
                    final messageIndex = controller.isTyping.value ? index - 1 : index;
                    final message = controller.currentMessages[
                      controller.currentMessages.length - 1 - messageIndex
                    ];
                    
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: MessageBubble(message: message),
                    );
                  },
                ),
            ),
          ),
        ],
      ),
    );
  }

  void _showClearChatDialog(BuildContext context, PashuController controller) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Clear Chat', 
          style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('This will clear all messages in the current chat.',
          style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: AppColors.inputHint)),
          ),
          ElevatedButton(
            onPressed: () {
              controller.startNewChat();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('Clear', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
