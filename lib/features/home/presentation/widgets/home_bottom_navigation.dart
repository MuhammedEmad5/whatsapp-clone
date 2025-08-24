import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class HomeBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final bool isDark;

  const HomeBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.getBottomNavBackgroundColor(isDark),
        border: Border(
          top: BorderSide(
            color: AppColors.getBorderColor(isDark),
            width: 0.5,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.getBottomNavBackgroundColor(isDark),
        selectedItemColor: AppColors.whatsappGreen,
        unselectedItemColor: AppColors.getTextSecondaryColor(isDark),
        selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        elevation: 0,
        items: [
          _buildChatsItem(),
          _buildUpdatesItem(),
          _buildCommunitiesItem(),
          _buildCallsItem(),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildChatsItem() {
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: currentIndex == 0 ? AppColors.whatsappGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          Icons.chat_rounded,
          size: 24,
          color: currentIndex == 0 ? Colors.white : AppColors.getTextSecondaryColor(isDark),
        ),
      ),
      label: 'Chats',
    );
  }

  BottomNavigationBarItem _buildUpdatesItem() {
    return BottomNavigationBarItem(
      icon: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: currentIndex == 1 ? AppColors.whatsappGreen : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.circle_outlined,
                  size: 24,
                  color: currentIndex == 1 ? Colors.white : AppColors.getTextSecondaryColor(isDark),
                ),
                Icon(
                  Icons.circle_outlined,
                  size: 16,
                  color: currentIndex == 1 ? Colors.white : AppColors.getTextSecondaryColor(isDark),
                ),
                Icon(
                  Icons.circle_outlined,
                  size: 10,
                  color: currentIndex == 1 ? Colors.white : AppColors.getTextSecondaryColor(isDark),
                ),
              ],
            ),
          ),
          if (currentIndex != 1)
            Positioned(
              top: 0,
              right: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.whatsappGreen,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
      label: 'Updates',
    );
  }

  BottomNavigationBarItem _buildCommunitiesItem() {
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: currentIndex == 2 ? const Color(0xFF25D366) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          Icons.people_outline,
          size: 24,
          color: currentIndex == 2 ? Colors.white : (isDark ? Colors.grey[400] : Colors.grey[600]),
        ),
      ),
      label: 'Communities',
    );
  }

  BottomNavigationBarItem _buildCallsItem() {
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: currentIndex == 3 ? const Color(0xFF25D366) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          Icons.call,
          size: 24,
          color: currentIndex == 3 ? Colors.white : (isDark ? Colors.grey[400] : Colors.grey[600]),
        ),
      ),
      label: 'Calls',
    );
  }
}
