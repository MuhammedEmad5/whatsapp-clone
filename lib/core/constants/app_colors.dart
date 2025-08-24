import 'package:flutter/material.dart';

class AppColors {
  // WhatsApp Brand Colors
  static const Color whatsappGreen = Color(0xFF25D366);
  static const Color whatsappGreenLight = Color(0xFF128C7E);
  
  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0B1014);
  static const Color darkAppBar = Color(0xFF0B1014);
  static const Color darkSurface = Color(0xFF202C33);
  static const Color darkBorder = Color(0xFF3C4144);
  static const Color darkDivider = Color(0xFF2A2F32);
  
  // Light Theme Colors
  static const Color lightBackground = Colors.white;
  static const Color lightAppBar = Color(0xFF128C7E);
  static const Color lightSurface = Color(0xFFF0F2F5);
  static const Color lightBorder = Color(0xFFE1E5E9);
  
  // Text Colors
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Color(0xFFB3B3B3);
  static const Color darkTextTertiary = Color(0xFF8E8E8E);
  
  static const Color lightTextPrimary = Colors.black;
  static const Color lightTextSecondary = Color(0xFF666666);
  static const Color lightTextTertiary = Color(0xFF8E8E8E);
  
  // Status Colors
  static const Color onlineStatus = Color(0xFF25D366);
  static const Color unreadBadge = Color(0xFF25D366);
  
  // Filter Chip Colors
  static const Color filterChipSelected = Color(0xFF25D366);
  static const Color filterChipUnselectedDark = Color(0xFF202C33);
  static const Color filterChipUnselectedLight = Color(0xFFF0F2F5);
  static const Color filterChipBorderDark = Color(0xFF3C4144);
  static const Color filterChipBorderLight = Color(0xFFE1E5E9);
  
  // Bottom Navigation Colors
  static const Color bottomNavBackgroundDark = Color(0xFF0B1014);
  static const Color bottomNavBackgroundLight = Colors.white;
  static const Color bottomNavBorder = Color(0xFF2A2F32);
  
  // Search Bar Colors
  static const Color searchBarDark = Color(0xFF202C33);
  static const Color searchBarLight = Color(0xFFF0F2F5);
  
  // Menu Colors
  static const Color menuBackgroundDark = Color(0xFF202C33);
  static const Color menuBackgroundLight = Colors.white;
  
  // Archive Section Colors
  static const Color archiveBadgeBackground = Color(0xFF25D366);
  static const Color archiveBadgeText = Colors.white;
  
  // Floating Action Button Colors
  static const Color fabBackground = Color(0xFF25D366);
  static const Color fabIcon = Colors.white;
  
  // Helper methods for theme-aware colors
  static Color getBackgroundColor(bool isDark) {
    return isDark ? darkBackground : lightBackground;
  }
  
  static Color getAppBarColor(bool isDark) {
    return isDark ? darkAppBar : lightAppBar;
  }
  
  static Color getSurfaceColor(bool isDark) {
    return isDark ? darkSurface : lightSurface;
  }
  
  static Color getBorderColor(bool isDark) {
    return isDark ? darkBorder : lightBorder;
  }
  
  static Color getTextPrimaryColor(bool isDark) {
    return isDark ? darkTextPrimary : lightTextPrimary;
  }
  
  static Color getTextSecondaryColor(bool isDark) {
    return isDark ? darkTextSecondary : lightTextSecondary;
  }
  
  static Color getTextTertiaryColor(bool isDark) {
    return isDark ? darkTextTertiary : lightTextTertiary;
  }
  
  static Color getFilterChipUnselectedColor(bool isDark) {
    return isDark ? filterChipUnselectedDark : filterChipUnselectedLight;
  }
  
  static Color getFilterChipBorderColor(bool isDark) {
    return isDark ? filterChipBorderDark : filterChipBorderLight;
  }
  
  static Color getSearchBarColor(bool isDark) {
    return isDark ? searchBarDark : searchBarLight;
  }
  
  static Color getMenuBackgroundColor(bool isDark) {
    return isDark ? menuBackgroundDark : menuBackgroundLight;
  }
  
  static Color getBottomNavBackgroundColor(bool isDark) {
    return isDark ? bottomNavBackgroundDark : bottomNavBackgroundLight;
  }
} 