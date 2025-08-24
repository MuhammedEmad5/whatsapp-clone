import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/theme_provider.dart';
import '../providers/home_providers.dart';

class HomeFilterChips extends StatelessWidget {
  const HomeFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Container(
      height: 32,
      margin: const EdgeInsets.only(left: 16, bottom: 8),
      child: Consumer<HomeProvider>(
        builder: (context, homeProvider, child) {
          return ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildFilterChip('All', homeProvider.selectedFilter == 'All', isDark, () {
                homeProvider.setFilter('All');
              }),
              const SizedBox(width: 8),
              _buildFilterChip('Unread', homeProvider.selectedFilter == 'Unread', isDark, () {
                homeProvider.setFilter('Unread');
              }),
              const SizedBox(width: 8),
              _buildFilterChip('Favorites', homeProvider.selectedFilter == 'Favorites', isDark, () {
                homeProvider.setFilter('Favorites');
              }),
              const SizedBox(width: 8),
              _buildFilterChip('Groups', homeProvider.selectedFilter == 'Groups', isDark, () {
                homeProvider.setFilter('Groups');
              }),
              const SizedBox(width: 8),
              _buildAddFilterChip(isDark),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, bool isDark, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.whatsappGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.whatsappGreen : AppColors.getBorderColor(isDark),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.getTextPrimaryColor(isDark),
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildAddFilterChip(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.getBorderColor(isDark),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.add,
            color: AppColors.getTextSecondaryColor(isDark),
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            'Add',
            style: TextStyle(
              color: AppColors.getTextSecondaryColor(isDark),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
