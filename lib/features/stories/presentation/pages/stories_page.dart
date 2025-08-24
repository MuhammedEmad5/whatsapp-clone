import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/animations/animations.dart';
import '../providers/stories_providers.dart';
import 'story_viewer_page.dart';
import '../../domain/entities/story_entity.dart';

class StoriesPage extends StatefulWidget {
  const StoriesPage({super.key});

  @override
  State<StoriesPage> createState() => _StoriesPageState();
}

class _StoriesPageState extends State<StoriesPage> {
  List<Map<String, dynamic>> _statusStories = [];

  @override
  void initState() {
    super.initState();
    _statusStories = _getStatusStories();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StoriesProvider>().loadStories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(isDark),
      appBar: AppBar(
        backgroundColor: AppColors.getAppBarColor(isDark),
        elevation: 0,
        title: Text(
          'Status',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.search,
              color: Colors.white,
            ),
            onPressed: () {
              // Handle search
            },
          ),
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: Colors.white,
            ),
            onPressed: () {
              _resetAllStoriesToUnviewed();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All stories reset to unviewed'),
                  backgroundColor: AppColors.whatsappGreen,
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(
              Icons.more_vert,
              color: Colors.white,
            ),
            onPressed: () {
              // Handle more options
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

          // Horizontal scrollable status stories
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _statusStories.length,
              itemBuilder: (context, index) {
                final statusData = _statusStories[index];
                return _buildStatusCard(statusData, isDark);
              },
            ),
          ),


          // Channels section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Channels',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.getTextPrimaryColor(isDark),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Explore',
                    style: TextStyle(
                      color: AppColors.whatsappGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Channels list
          ..._getChannelsData().map((channel) => 
            _buildChannelItem(channel, isDark)).toList(),

          const SizedBox(height: 24),

          // Find channels section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Find channels to follow',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.getTextPrimaryColor(isDark),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Find channels list
          ..._getFindChannelsData().map((channel) => 
            _buildFindChannelItem(channel, isDark)).toList(),

          const SizedBox(height: 100), // Bottom padding
            ],
          ),
        ),
      ),
    );
  }

  // Static data for status stories
  List<Map<String, dynamic>> _getStatusStories() {
    return [
      {
        'isAddStatus': true,
        'name': 'Add status',
        'hasStory': false,
      },
      {
        'isAddStatus': false,
        'name': 'osama Yasser',
        'hasStory': true,
        'time': '2 hours ago',
        'image': 'assets/images/me010.jpg',
        'userId': 'mariam_yasser',
        'hasViewedStories': false,
        'stories': [
          {
            'id': 1,
            'content': 'assets/images/me010.jpg',
            'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
            'type': 'image',
          },
          {
            'id': 2,
            'content': 'assets/images/mohamed_ali.jpg',
            'timestamp': DateTime.now().subtract(const Duration(hours: 1)),
            'type': 'image',
          },
        ],
      },
      {
        'isAddStatus': false,
        'name': 'omar Emad',
        'hasStory': true,
        'time': '4 hours ago',
        'image': 'assets/images/mohamed_ali.jpg',
        'userId': 'nada_emad',
        'hasViewedStories': false,
        'stories': [
          {
            'id': 3,
            'content': 'assets/images/mohamed_ali.jpg',
            'timestamp': DateTime.now().subtract(const Duration(hours: 4)),
            'type': 'image',
          },
          {
            'id': 4,
            'content': 'assets/images/me010.jpg',
            'timestamp': DateTime.now().subtract(const Duration(hours: 3)),
            'type': 'image',
          },
        ],
      },
      {
        'isAddStatus': false,
        'name': 'Alaa Gamal',
        'hasStory': true,
        'time': '1 day ago',
        'image': 'assets/images/me010.jpg',
        'userId': 'alaa_gamal',
        'hasViewedStories': false,
        'stories': [
          {
            'id': 5,
            'content': 'assets/images/me010.jpg',
            'timestamp': DateTime.now().subtract(const Duration(days: 1)),
            'type': 'image',
          },
        ],
      },
      {
        'isAddStatus': false,
        'name': 'Hassan Ali',
        'hasStory': true,
        'time': '2 days ago',
        'image': 'assets/images/mohamed_ali.jpg',
        'userId': 'hassan_ali',
        'hasViewedStories': false,
        'stories': [
          {
            'id': 6,
            'content': 'assets/images/mohamed_ali.jpg',
            'timestamp': DateTime.now().subtract(const Duration(days: 2)),
            'type': 'image',
          },
          {
            'id': 7,
            'content': 'assets/images/me010.jpg',
            'timestamp': DateTime.now().subtract(const Duration(days: 1, hours: 12)),
            'type': 'image',
          },
        ],
      },
    ];
  }

  // Static data for channels
  List<Map<String, dynamic>> _getChannelsData() {
    return [
      {
        'icon': Icons.work,
        'title': 'Dev.Jobs 📱',
        'subtitle': '📷 Photo',
        'time': '8/20/25',
      },
      {
        'icon': Icons.business,
        'title': 'Scope Agency',
        'subtitle': '🔗 ⭐ Great Job Opportunity as a Re...',
        'time': '7/25/24',
      },
    ];
  }

  // Static data for find channels
  List<Map<String, dynamic>> _getFindChannelsData() {
    return [
      {
        'name': 'LANA🖤',
        'followers': '270K followers',
        'image': 'assets/images/me010.jpg',
      },
      {
        'name': 'حزين~',
        'followers': '180K followers',
        'image': 'assets/images/mohamed_ali.jpg',
      },
      {
        'name': 'أيمن الله • أحمله الحمزاوي',
        'followers': '150K followers',
        'image': 'assets/images/me010.jpg',
      },
    ];
  }

  Widget _buildStatusCard(Map<String, dynamic> statusData, bool isDark) {
    return GestureDetector(
      onTap: () => _onStoryTap(context, statusData),
      child: Container(
        width: 70,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: statusData['hasStory'] == true
                        ? Border.all(
                            color: statusData['hasViewedStories'] == true
                                ? Colors.grey[600]! // Darker gray for viewed stories
                                : AppColors.whatsappGreen, // Green for unviewed stories
                            width: 2,
                          )
                        : null,
                  ),
                  child: Opacity(
                    opacity: statusData['hasViewedStories'] == true ? 0.7 : 1.0,
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: statusData['isAddStatus'] == true 
                          ? AppColors.getSurfaceColor(isDark)
                          : Colors.grey[300],
                      backgroundImage: statusData['image'] != null 
                          ? AssetImage(statusData['image'])
                          : null,
                      child: statusData['isAddStatus'] == true
                          ? Icon(
                              Icons.person,
                              color: AppColors.getTextSecondaryColor(isDark),
                              size: 30,
                            )
                          : null,
                    ),
                  ),
                ),
                if (statusData['isAddStatus'] == true)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: AppColors.whatsappGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              statusData['name'],
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.getTextPrimaryColor(isDark),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChannelItem(Map<String, dynamic> channel, bool isDark) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: AppColors.whatsappGreen,
        child: Icon(
          channel['icon'],
          color: Colors.white,
          size: 24,
        ),
      ),
      title: Text(
        channel['title'],
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppColors.getTextPrimaryColor(isDark),
          fontSize: 16,
        ),
      ),
      subtitle: Text(
        channel['subtitle'],
        style: TextStyle(
          color: AppColors.getTextSecondaryColor(isDark),
          fontSize: 14,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        channel['time'],
        style: TextStyle(
          fontSize: 12,
          color: AppColors.getTextSecondaryColor(isDark),
        ),
      ),
    );
  }

  Widget _buildFindChannelItem(Map<String, dynamic> channel, bool isDark) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: Colors.grey[300],
        backgroundImage: AssetImage(channel['image']),
        onBackgroundImageError: (exception, stackTrace) {
          // Handle error
        },
      ),
      title: Text(
        channel['name'],
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: AppColors.getTextPrimaryColor(isDark),
          fontSize: 16,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        channel['followers'],
        style: TextStyle(
          color: AppColors.getTextSecondaryColor(isDark),
          fontSize: 12,
        ),
      ),
      trailing: ElevatedButton(
        onPressed: () {
          // Handle follow
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.whatsappGreen,
          foregroundColor: Colors.white,
          minimumSize: const Size(70, 32),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'Follow',
          style: TextStyle(fontSize: 12),
        ),
      ),
    );
  }

  void _onStoryTap(BuildContext context, Map<String, dynamic> statusData) {
    if (statusData['isAddStatus'] == true) {
      // Handle add status action
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add status feature coming soon'),
          backgroundColor: AppColors.whatsappGreen,
        ),
      );
      return;
    }

    // Navigate to story viewer with animation
    _navigateToStoryViewer(context, statusData);
  }

  void _navigateToStoryViewer(BuildContext context, Map<String, dynamic> statusData) {
    // Get all stories for this person
    final List<Map<String, dynamic>> personStories = statusData['stories'] ?? [];
    
    // Convert to StoryEntity objects
    final List<StoryEntity> stories = personStories.map((storyData) {
      return StoryEntity(
        id: storyData['id'],
        userId: statusData['userId'],
        userName: statusData['name'],
        userAvatar: statusData['image'],
        content: storyData['content'],
        timestamp: storyData['timestamp'],
        isViewed: false,
        type: StoryType.image,
        duration: const Duration(seconds: 5),
      );
    }).toList();

    // Mark all stories as viewed for this user
    _markStoriesAsViewed(statusData['userId']);

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => StoryViewerPage(
          initialIndex: 0,
          stories: stories, // Pass all stories for this person
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Zoom and fade animation like WhatsApp
          const begin = 0.8;
          const end = 1.0;
          const curve = Curves.easeInOut;

          var scaleTween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );
          var fadeIn = Tween(begin: 0.0, end: 1.0).chain(
            CurveTween(curve: curve),
          );

          return ScaleTransition(
            scale: animation.drive(scaleTween),
            child: FadeTransition(
              opacity: animation.drive(fadeIn),
              child: child,
            ),
          );
        },
        transitionDuration: AppAnimations.normal,
        reverseTransitionDuration: AppAnimations.fast,
      ),
    );
  }

  void _markStoriesAsViewed(String userId) {
    setState(() {
      // Find the status data for this user and mark stories as viewed
      for (int i = 0; i < _statusStories.length; i++) {
        if (_statusStories[i]['userId'] == userId) {
          // Update the hasViewedStories field
          _statusStories[i]['hasViewedStories'] = true;
          break;
        }
      }
    });
  }

  // Method to reset all stories to unviewed (for testing purposes)
  void _resetAllStoriesToUnviewed() {
    setState(() {
      for (int i = 0; i < _statusStories.length; i++) {
        if (_statusStories[i]['hasStory'] == true) {
          _statusStories[i]['hasViewedStories'] = false;
        }
      }
    });
  }
}