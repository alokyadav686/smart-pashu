import 'package:flutter/material.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import '../controllers/pashu_controller.dart';

class ChatDialogs {
  static void showDeleteConfirmation(BuildContext context, PashuController controller, String sessionId) {
    Future.delayed(Duration.zero, () {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppColors.card,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Delete Chat', 
            style: TextStyle(color: AppColors.textPrimary)),
          content: const Text('This chat will be permanently deleted.',
            style: TextStyle(color: AppColors.textSecondary)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: AppColors.inputHint)),
            ),
            ElevatedButton(
              onPressed: () {
                controller.deleteChat(sessionId);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text('Delete', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    });
  }
}
