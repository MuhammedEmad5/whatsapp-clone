import 'package:flutter/material.dart';
import '../../../home/domain/entities/chat_entity.dart';
import 'contact_info_dialog.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ChatEntity chat;

  const ChatAppBar({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 30,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      title: GestureDetector(
        onTap: () => _showContactInfo(context),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey[300],
              backgroundImage: chat.avatar != null ? AssetImage(chat.avatar!) : null,
              child: chat.avatar == null
                  ? Text(
                      chat.name.isNotEmpty ? chat.name[0].toUpperCase() : '?',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    chat.isOnline ? 'online' : 'last seen recently',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.videocam),
          onPressed: () => _makeVideoCall(context),
        ),
        IconButton(
          icon: const Icon(Icons.call),
          onPressed: () => _makeVoiceCall(context),
        ),
        PopupMenuButton<String>(
          onSelected: (value) => _handleMenuAction(context, value),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'view_contact',
              child: Text('View contact'),
            ),
            const PopupMenuItem(
              value: 'media',
              child: Text('Media, links, and docs'),
            ),
            const PopupMenuItem(
              value: 'search',
              child: Text('Search'),
            ),
            const PopupMenuItem(
              value: 'mute',
              child: Text('Mute notifications'),
            ),
            const PopupMenuItem(
              value: 'wallpaper',
              child: Text('Wallpaper'),
            ),
            const PopupMenuItem(
              value: 'more',
              child: Text('More'),
            ),
          ],
        ),
      ],
    );
  }

  void _showContactInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ContactInfoDialog(chat: chat),
    );
  }

  void _makeVideoCall(BuildContext context) {
    // Handle video call
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Video call feature coming soon!')),
    );
  }

  void _makeVoiceCall(BuildContext context) {
    // Handle voice call
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Voice call feature coming soon!')),
    );
  }

  void _handleMenuAction(BuildContext context, String value) {
    switch (value) {
      case 'view_contact':
        _showContactInfo(context);
        break;
      case 'media':
        // Handle media
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Media feature coming soon!')),
        );
        break;
      case 'search':
        // Handle search
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Search feature coming soon!')),
        );
        break;
      case 'mute':
        // Handle mute
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mute feature coming soon!')),
        );
        break;
      case 'wallpaper':
        // Handle wallpaper
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Wallpaper feature coming soon!')),
        );
        break;
      case 'more':
        // Handle more
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('More features coming soon!')),
        );
        break;
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}