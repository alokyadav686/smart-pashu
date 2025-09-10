import 'package:cattle_app/app/modules/pashu-ai/widgets/chat_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import '../controllers/pashu_controller.dart';

class DrawerChatSessions extends StatelessWidget {
  final PashuController controller;

  const DrawerChatSessions({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.chatHistory.isEmpty
      ? _buildEmptyState(context)
      : ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.chatHistory.length,
          itemBuilder: (context, index) {
            final session = controller.chatHistory[index];
            
            return Obx(() {
              final isCurrentSession = 
                controller.currentSession.value?.id == session.id;
              
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: isCurrentSession 
                    ? AppColors.primary.withOpacity(0.15)
                    : AppColors.card.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isCurrentSession 
                      ? AppColors.primary.withOpacity(0.4)
                      : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: isCurrentSession ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ] : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      controller.loadChatSession(session);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          // Session Icon
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isCurrentSession 
                                ? AppColors.primary.withOpacity(0.3)
                                : AppColors.background.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isCurrentSession 
                                  ? AppColors.primary.withOpacity(0.5)
                                  : Colors.transparent,
                                width: 1,
                              ),
                            ),
                            child: Icon(
                              Icons.chat_bubble_rounded,
                              color: isCurrentSession 
                                ? AppColors.primary 
                                : AppColors.inputHint,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 16),
                          
                          // Session Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  session.title,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: isCurrentSession 
                                      ? FontWeight.bold 
                                      : FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time_rounded,
                                      size: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      _formatDate(session.createdAt),
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: isCurrentSession
                                          ? AppColors.primary.withOpacity(0.2)
                                          : AppColors.inputHint.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        '${session.messages.length} msgs',
                                        style: TextStyle(
                                          color: isCurrentSession
                                            ? AppColors.primary
                                            : AppColors.textSecondary,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          
                          // Options Menu
                          PopupMenuButton(
                            icon: Icon(
                              Icons.more_vert_rounded, 
                              color: AppColors.inputHint,
                              size: 20,
                            ),
                            color: AppColors.card,
                            elevation: 12,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.edit_rounded, 
                                      color: AppColors.primary,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Rename',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  // TODO: Implement rename functionality
                                },
                              ),
                              PopupMenuItem(
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.delete_outline_rounded, 
                                      color: Colors.redAccent,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Delete Chat',
                                      style: TextStyle(
                                        color: Colors.redAccent,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () => ChatDialogs.showDeleteConfirmation(
                                  context, 
                                  controller, 
                                  session.id
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            });
          },
        ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.2),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.chat_bubble_outline_rounded,
                size: 64,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No conversations yet',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start your first chat to begin building\nyour conversation history',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      return '$difference days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
