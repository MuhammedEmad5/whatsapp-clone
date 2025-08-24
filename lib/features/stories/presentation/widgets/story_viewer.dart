import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stories_providers.dart';

class StoryViewer extends StatefulWidget {
  const StoryViewer({super.key});

  @override
  State<StoryViewer> createState() => _StoryViewerState();
}

class _StoryViewerState extends State<StoryViewer>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    );
    _startProgress();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _startProgress() {
    _progressController.forward().then((_) {
      _nextStory();
    });
  }

  void _nextStory() {
    final storiesProvider = context.read<StoriesProvider>();
    if (storiesProvider.currentStoryIndex < storiesProvider.stories.length - 1) {
      storiesProvider.nextStory();
      _progressController.reset();
      _startProgress();
    } else {
      Navigator.pop(context);
    }
  }

  void _previousStory() {
    final storiesProvider = context.read<StoriesProvider>();
    if (storiesProvider.currentStoryIndex > 0) {
      storiesProvider.previousStory();
      _progressController.reset();
      _startProgress();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoriesProvider>(
      builder: (context, storiesProvider, child) {
        final story = storiesProvider.currentStory;
        if (story == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
          children: [
            // Story content
            GestureDetector(
              onTapUp: (details) {
                final screenWidth = MediaQuery.of(context).size.width;
                final tapPosition = details.globalPosition.dx;

                if (tapPosition < screenWidth * 0.3) {
                  _previousStory();
                } else if (tapPosition > screenWidth * 0.7) {
                  _nextStory();
                } else {
                  // Pause/resume
                  if (_progressController.isAnimating) {
                    _progressController.stop();
                  } else {
                    _progressController.forward();
                  }
                }
              },
              onLongPressStart: (_) => _progressController.stop(),
              onLongPressEnd: (_) => _progressController.forward(),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(story.content),
                    fit: BoxFit.cover,
                    onError: (exception, stackTrace) {
                      // Handle image load error
                    },
                  ),
                ),
                child: story.content.isEmpty
                    ? Container(
                  color: Colors.grey[800],
                  child: const Center(
                    child: Icon(
                      Icons.image,
                      size: 64,
                      color: Colors.white,
                    ),
                  ),
                )
                    : null,
              ),
            ),

            // Top gradient overlay
            Container(
              height: 200,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black54,
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            // Progress bars
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Progress indicators
                    Row(
                      children: List.generate(
                        storiesProvider.stories.length,
                            (index) => Expanded(
                          child: Container(
                            height: 2,
                            margin: const EdgeInsets.symmetric(horizontal: 1),
                            decoration: BoxDecoration(
                              color: Colors.white30,
                              borderRadius: BorderRadius.circular(1),
                            ),
                            child: AnimatedBuilder(
                              animation: _progressController,
                              builder: (context, child) {
                                double progress = 0;
                                if (index < storiesProvider.currentStoryIndex) {
                                  progress = 1;
                                } else if (index == storiesProvider.currentStoryIndex) {
                                  progress = _progressController.value;
                                }

                                return LinearProgressIndicator(
                                  value: progress,
                                  backgroundColor: Colors.transparent,
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Story header
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.grey[300],
                          backgroundImage: story.userAvatar != null
                              ? AssetImage(story.userAvatar!)
                              : null,
                          child: story.userAvatar == null
                              ? Text(
                            story.userName.isNotEmpty
                                ? story.userName[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                story.userName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                _getTimeAgo(story.timestamp),
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.more_vert,
                            color: Colors.white,
                          ),
                          onPressed: () => _showStoryOptions(context),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: Colors.white,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Bottom message input (if it's your own story)
            if (story.userId == 'me')
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white30),
                          ),
                          child: const Text(
                            'Send message',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          // Handle like
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.share,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          // Handle share
                        },
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  void _showStoryOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.share, color: Colors.white),
              title: const Text('Share', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.copy, color: Colors.white),
              title: const Text('Copy link', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.report, color: Colors.white),
              title: const Text('Report', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  String _getTimeAgo(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}