import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/chat_entity.dart';

class ChatListItem extends StatelessWidget {
  final ChatEntity chat;
  final VoidCallback? onTap;

  const ChatListItem({
    super.key,
    required this.chat,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Container(
      color: AppColors.getBackgroundColor(isDark),
      child: ListTile(
        leading: _buildAvatar(),
        title: _buildTitle(isDark),
        subtitle: _buildSubtitle(isDark),
        trailing: _buildTrailing(isDark),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }

  Widget _buildAvatar() {
    if (chat.id == 'archived') {
      return const CircleAvatar(
        backgroundColor: Colors.grey,
        child: Icon(Icons.archive, color: Colors.white),
      );
    }

    return Stack(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.grey[300],
          backgroundImage: chat.avatar != null ? AssetImage(chat.avatar!) : null,
          child: chat.avatar == null
              ? Text(
            chat.name.isNotEmpty ? chat.name[0].toUpperCase() : '?',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          )
              : null,
        ),
      ],
    );
  }

  Widget _buildTitle(bool isDark) {
    return Row(
      children: [
        Expanded(
          child: Text(
            chat.name,
            style: TextStyle(
              fontWeight: chat.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
              fontSize: 16,
              color: AppColors.getTextPrimaryColor(isDark),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (chat.isPinned)
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Icon(Icons.push_pin, size: 16, color: AppColors.getTextSecondaryColor(isDark)),
          ),
      ],
    );
  }

  Widget _buildSubtitle(bool isDark) {
    if (chat.id == 'archived') {
      return Text(
        'Archived',
        style: TextStyle(
          color: AppColors.getTextSecondaryColor(isDark),
        ),
      );
    }

    return Text(
      chat.lastMessage ?? '',
      style: TextStyle(
        color: chat.unreadCount > 0 
            ? AppColors.getTextPrimaryColor(isDark)
            : AppColors.getTextSecondaryColor(isDark),
        fontWeight: chat.unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
        fontSize: 14,
      ),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }

  Widget _buildTrailing(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (chat.lastMessageTime != null)
          Text(
            _formatTime(chat.lastMessageTime!),
            style: TextStyle(
              color: chat.unreadCount > 0
                  ? AppColors.whatsappGreen
                  : AppColors.getTextSecondaryColor(isDark),
              fontSize: 12,
              fontWeight: chat.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        const SizedBox(height: 4),
        if (chat.unreadCount > 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: const BoxDecoration(
              color: AppColors.unreadBadge,
              shape: BoxShape.circle,
            ),
            child: Text(
              chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays == 0) {
      return DateFormat('HH:mm').format(time);
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return DateFormat('EEEE').format(time);
    } else {
      return DateFormat('dd/MM/yyyy').format(time);
    }
  }
}