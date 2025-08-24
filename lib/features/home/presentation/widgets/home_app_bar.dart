import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/constants/app_colors.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return AppBar(
      backgroundColor: AppColors.getAppBarColor(isDark),
      title: const Text(
        'WhatsApp',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
      elevation: 0,
      scrolledUnderElevation: 0.0,
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
          icon: const Icon(
            Icons.camera_alt_outlined,
            color: Colors.white,
            size: 24,
          ),
          onPressed: () {},
        ),
        _buildMenuButton(context, isDark, themeProvider),
      ],
    );
  }

  Widget _buildMenuButton(BuildContext context, bool isDark, ThemeProvider themeProvider) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert, color: Colors.white),
      color: AppColors.getMenuBackgroundColor(isDark),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onSelected: (value) => _handleMenuSelection(context, value),
      itemBuilder: (context) => _buildMenuItems(isDark, themeProvider),
    );
  }

  List<PopupMenuEntry<String>> _buildMenuItems(bool isDark, ThemeProvider themeProvider) {
    return [
      _buildMenuItem(
        'new_group',
        Icons.group_add,
        'New group',
        isDark,
      ),
      _buildMenuItem(
        'new_broadcast',
        Icons.broadcast_on_personal,
        'New broadcast',
        isDark,
      ),
      _buildMenuItem(
        'linked_devices',
        Icons.qr_code,
        'Linked devices',
        isDark,
      ),
      _buildMenuItem(
        'starred',
        Icons.star,
        'Starred messages',
        isDark,
      ),
      const PopupMenuDivider(),
      _buildMenuItem(
        'theme',
        themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
        themeProvider.isDarkMode ? 'Light mode' : 'Dark mode',
        isDark,
      ),
      const PopupMenuDivider(),
      _buildMenuItem(
        'settings',
        Icons.settings,
        'Settings',
        isDark,
      ),
    ];
  }

  PopupMenuItem<String> _buildMenuItem(String value, IconData icon, String text, bool isDark) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.getTextPrimaryColor(isDark),
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: AppColors.getTextPrimaryColor(isDark),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuSelection(BuildContext context, String value) {
    switch (value) {
      case 'new_group':
        // Handle new group
        break;
      case 'new_broadcast':
        // Handle new broadcast
        break;
      case 'linked_devices':
        // Handle linked devices
        break;
      case 'starred':
        // Handle starred messages
        break;
      case 'theme':
        context.read<ThemeProvider>().toggleTheme();
        break;
      case 'settings':
        // Handle settings
        break;
    }
  }
}
