import 'package:flutter/material.dart';
import '../../data/models/story_model.dart';
import '../../domain/entities/story_entity.dart';

class StoriesProvider extends ChangeNotifier {
  List<StoryEntity> _stories = [];
  bool _isLoading = false;
  int _currentStoryIndex = 0;

  List<StoryEntity> get stories => _stories;
  bool get isLoading => _isLoading;
  int get currentStoryIndex => _currentStoryIndex;

  Future<void> loadStories() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 300));
      final storyModels = StoryModel.getSampleStories();
      _stories = storyModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      debugPrint('Error loading stories: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void viewStory(int index) {
    if (index < _stories.length) {
      _currentStoryIndex = index;
      _stories[index] = _stories[index].copyWith(isViewed: true);
      notifyListeners();
    }
  }

  void nextStory() {
    if (_currentStoryIndex < _stories.length - 1) {
      _currentStoryIndex++;
      viewStory(_currentStoryIndex);
    }
  }

  void previousStory() {
    if (_currentStoryIndex > 0) {
      _currentStoryIndex--;
      viewStory(_currentStoryIndex);
    }
  }

  void setCurrentStoryIndex(int index) {
    _currentStoryIndex = index;
    notifyListeners();
  }

  void setStories(List<StoryEntity> stories) {
    _stories = stories;
    _currentStoryIndex = 0;
    notifyListeners();
  }

  bool areAllStoriesViewedForUser(String userId) {
    return _stories.where((story) => story.userId == userId).every((story) => story.isViewed);
  }

  StoryEntity? get currentStory {
    if (_currentStoryIndex < _stories.length) {
      return _stories[_currentStoryIndex];
    }
    return null;
  }

  List<StoryEntity> get myStories {
    return _stories.where((story) => story.userId == 'me').toList();
  }

  List<StoryEntity> get otherStories {
    return _stories.where((story) => story.userId != 'me').toList();
  }
}