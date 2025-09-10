import 'package:cattle_app/app/modules/pashu-ai/widgets/drawer_chat_session.dart';
import 'package:cattle_app/app/modules/pashu-ai/widgets/drawer_footer.dart';
import 'package:cattle_app/app/modules/pashu-ai/widgets/drawer_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:cattle_app/app/core/constants/app_colors.dart';
import '../controllers/pashu_controller.dart';
import 'drawer_header.dart' as custom;

class ChatDrawer extends StatelessWidget {
  final PashuController controller;

  const ChatDrawer({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      width: MediaQuery.of(context).size.width * 0.85,
      child: SafeArea(
        child: Column(
          children: [
            // Fixed height header that won't overflow
            custom.DrawerHeader(controller: controller),
            
            // Flexible search bar
            const Flexible(
              flex: 0, // Don't expand
              child: DrawerSearchBar(),
            ),
            
            // Expandable scrollable chat sessions list
            Expanded(
              child: DrawerChatSessions(controller: controller),
            ),
            
            // Fixed footer
            DrawerFooter(controller: controller),
          ],
        ),
      ),
    );
  }
}
