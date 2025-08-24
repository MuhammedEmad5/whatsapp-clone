import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../chat/presentation/pages/chat_page.dart';
import '../../../stories/presentation/pages/stories_page.dart';
import '../../../../core/animations/chat_page_route.dart';
import '../providers/home_providers.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/home_filter_chips.dart';
import 'chat_list_item.dart';

class ChatsTab extends StatefulWidget {
  const ChatsTab({super.key});

  @override
  State<ChatsTab> createState() => _ChatsTabState();
}

class _ChatsTabState extends State<ChatsTab> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(isDark),
      appBar: const HomeAppBar(),
      body: Column(
        children: [
          const HomeSearchBar(),
          const HomeFilterChips(),
          Expanded(
            child: _buildChatList(isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList(bool isDark) {
    return Consumer<HomeProvider>(
      builder: (context, homeProvider, child) {
        if (homeProvider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.whatsappGreen),
          );
        }

        final chats = homeProvider.filteredChats;
        
        return ListView(
          children: [
            _buildArchivedSection(isDark),
            ...chats.map((chat) => ChatListItem(
              chat: chat,
              onTap: () => _navigateToChat(context, chat),
            )),
          ],
        );
      },
    );
  }

  Widget _buildArchivedSection(bool isDark) {
    return Container(
      color: AppColors.getBackgroundColor(isDark),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.getSurfaceColor(isDark),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.archive_outlined,
            color: AppColors.getTextSecondaryColor(isDark),
            size: 20,
          ),
        ),
        title: Text(
          'Archived',
          style: TextStyle(
            color: AppColors.getTextPrimaryColor(isDark),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          // Handle archived chats
        },
      ),
    );
  }

  void _navigateToChat(BuildContext context, dynamic chat) {
    Navigator.push(
      context,
      ChatPageRoute(chat: chat),
    );
  }
}
