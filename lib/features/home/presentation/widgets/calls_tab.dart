import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/theme_provider.dart';
import '../widgets/home_app_bar.dart';

class CallsTab extends StatelessWidget {
  const CallsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(isDark),
      appBar: const HomeAppBar(),
      body: _buildCallsContent(isDark),
    );
  }

  Widget _buildCallsContent(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.call,
            size: 80,
            color: AppColors.getTextSecondaryColor(isDark),
          ),
          const SizedBox(height: 24),
          Text(
            'Calls',
            style: TextStyle(
              color: AppColors.getTextPrimaryColor(isDark),
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your call history will appear here',
            style: TextStyle(
              color: AppColors.getTextSecondaryColor(isDark),
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCallButton(
                Icons.call,
                'New Call',
                AppColors.whatsappGreen,
                () {
                  // Handle new call
                },
              ),
              _buildCallButton(
                Icons.video_call,
                'New Video Call',
                AppColors.whatsappGreen,
                () {
                  // Handle new video call
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCallButton(IconData icon, String label, Color color, VoidCallback onPressed) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
