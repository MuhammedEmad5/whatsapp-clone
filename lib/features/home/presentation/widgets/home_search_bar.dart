import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/theme_provider.dart';
import '../providers/home_providers.dart';

class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({super.key});

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.getSearchBarColor(isDark),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Consumer<HomeProvider>(
        builder: (context, homeProvider, child) {
          // Sync controller with provider state
          if (_searchController.text != homeProvider.searchQuery) {
            _searchController.text = homeProvider.searchQuery;
          }
          
          return TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Ask Meta AI or Search',
              hintStyle: TextStyle(
                color: AppColors.getTextSecondaryColor(isDark),
                fontSize: 16,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: AppColors.getTextSecondaryColor(isDark),
                size: 20,
              ),
              suffixIcon: homeProvider.searchQuery.isNotEmpty
                  ? IconButton(
                      icon: Icon(
                        Icons.clear,
                        color: AppColors.getTextSecondaryColor(isDark),
                        size: 20,
                      ),
                      onPressed: () {
                        _searchController.clear();
                        homeProvider.searchChats('');
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            style: TextStyle(
              color: AppColors.getTextPrimaryColor(isDark),
              fontSize: 16,
            ),
            onChanged: (value) {
              homeProvider.searchChats(value);
            },
          );
        },
      ),
    );
  }
}
