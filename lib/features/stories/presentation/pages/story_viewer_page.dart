import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stories_providers.dart';
import '../widgets/story_viewer.dart';
import '../../domain/entities/story_entity.dart';

class StoryViewerPage extends StatefulWidget {
  final int initialIndex;
  final List<StoryEntity> stories;

  const StoryViewerPage({
    super.key,
    required this.initialIndex,
    required this.stories,
  });

  @override
  State<StoryViewerPage> createState() => _StoryViewerPageState();
}

class _StoryViewerPageState extends State<StoryViewerPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Set the stories for this person in the provider
      context.read<StoriesProvider>().setStories(widget.stories);
      context.read<StoriesProvider>().setCurrentStoryIndex(widget.initialIndex);
      context.read<StoriesProvider>().viewStory(widget.initialIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: const StoryViewer(),
    );
  }
}