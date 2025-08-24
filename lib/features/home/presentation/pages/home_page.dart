import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/home_providers.dart';
import '../widgets/home_bottom_navigation.dart';
import '../widgets/home_floating_action_button.dart';
import '../widgets/chats_tab.dart';
import '../widgets/updates_tab.dart';
import '../widgets/communities_tab.dart';
import '../widgets/calls_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ChatsTab(),
    const UpdatesTab(),
    const CommunitiesTab(),
    const CallsTab(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadChats();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(isDark),
      body: _pages[_currentIndex],
      bottomNavigationBar: HomeBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        isDark: isDark,
      ),
      floatingActionButton: const HomeFloatingActionButton(),
    );
  }
}