import 'package:flutter/material.dart';
import '../../data/models/chat_model.dart';
import '../../domain/entities/chat_entity.dart';

class HomeProvider extends ChangeNotifier {
  List<ChatEntity> _chats = [];
  List<ChatEntity> _filteredChats = [];
  bool _isLoading = false;
  String _searchQuery = '';
  int _selectedTabIndex = 0;
  String _selectedFilter = 'All';

  List<ChatEntity> get chats => _filteredChats;
  List<ChatEntity> get filteredChats => _applyFilter();
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  int get selectedTabIndex => _selectedTabIndex;
  String get selectedFilter => _selectedFilter;

  void setSelectedTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  List<ChatEntity> _applyFilter() {
    List<ChatEntity> filtered = List.from(_filteredChats);

    switch (_selectedFilter) {
      case 'All':
      // Return all chats
        break;
      case 'Unread':
        filtered = filtered.where((chat) => chat.unreadCount > 0).toList();
        break;
      case 'Favorites':
        filtered = filtered.where((chat) => chat.isPinned).toList();
        break;
      case 'Groups':
      // For demo purposes, filter chats that don't start with '+'
        filtered = filtered.where((chat) => !chat.name.startsWith('+')).toList();
        break;
    }

    return filtered;
  }

  Future<void> loadChats() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));
      _chats = ChatModel.getSampleChats();
      _filterChats();
    } catch (e) {
      debugPrint('Error loading chats: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchChats(String query) {
    _searchQuery = query;
    _filterChats();
    notifyListeners();
  }

  void _filterChats() {
    if (_searchQuery.isEmpty) {
      _filteredChats = List.from(_chats);
    } else {
      _filteredChats = _chats
          .where((chat) =>
      chat.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (chat.lastMessage?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false))
          .toList();
    }
  }

  void updateChatLastMessage(String chatId, String message) {
    final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
    if (chatIndex != -1) {
      _chats[chatIndex] = _chats[chatIndex].copyWith(
        lastMessage: message,
        lastMessageTime: DateTime.now(),
      );
      _filterChats();
      notifyListeners();
    }
  }

  void markChatAsRead(String chatId) {
    final chatIndex = _chats.indexWhere((chat) => chat.id == chatId);
    if (chatIndex != -1) {
      _chats[chatIndex] = _chats[chatIndex].copyWith(unreadCount: 0);
      _filterChats();
      notifyListeners();
    }
  }
}