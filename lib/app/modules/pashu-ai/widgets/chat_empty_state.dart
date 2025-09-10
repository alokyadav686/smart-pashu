import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import '../controllers/pashu_controller.dart';

class ChatEmptyState extends StatelessWidget {
  final PashuController controller;

  const ChatEmptyState({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              size: 60,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Welcome to Pashu AI!',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your intelligent cattle management assistant',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildSuggestionChip('Identify cattle breeds', Icons.pets),
              _buildSuggestionChip('Health monitoring', Icons.favorite),
              _buildSuggestionChip('Milk production', Icons.opacity),
              _buildSuggestionChip('Feeding tips', Icons.grass),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(String text, IconData icon) {
    return ActionChip(
      label: Text(text),
      avatar: Icon(icon, size: 18),
      onPressed: () {
        controller.messageController.text = text;
        HapticFeedback.lightImpact();
      },
      backgroundColor: AppColors.card,
      labelStyle: TextStyle(color: AppColors.textPrimary),
      side: BorderSide(color: AppColors.primary.withOpacity(0.3)),
    );
  }
}
