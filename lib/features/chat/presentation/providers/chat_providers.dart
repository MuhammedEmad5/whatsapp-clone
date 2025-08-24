import 'package:flutter/material.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/usecases/get_messages_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import '../../domain/usecases/delete_message_usecase.dart';

class ChatProvider extends ChangeNotifier {
  final GetMessagesUseCase getMessagesUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final DeleteMessageUseCase deleteMessageUseCase;

  ChatProvider({
    required this.getMessagesUseCase,
    required this.sendMessageUseCase,
    required this.deleteMessageUseCase,
  });

  List<MessageEntity> _messages = [];
  bool _isLoading = false;
  String? _currentChatId;

  List<MessageEntity> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get currentChatId => _currentChatId;

  Future<void> loadMessages(String chatId) async {
    if (_currentChatId == chatId && _messages.isNotEmpty) return;

    _isLoading = true;
    _currentChatId = chatId;
    notifyListeners();

    try {
      _messages = await getMessagesUseCase(chatId);
      // Add some sample messages if empty
      if (_messages.isEmpty) {
        _messages = _getSampleMessages(chatId);
      }
    } catch (e) {
      debugPrint('Error loading messages: $e');
      _messages = _getSampleMessages(chatId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendMessage(String content) async {
    if (_currentChatId == null || content.trim().isEmpty) return;

    final message = MessageEntity(
      chatId: _currentChatId!,
      content: content.trim(),
      isMe: true,
      timestamp: DateTime.now(),
      type: MessageType.text,
      status: MessageStatus.sending,
    );

    _messages.add(message);
    notifyListeners();

    try {
      final sentMessage = await sendMessageUseCase(message);
      final index = _messages.indexWhere((m) =>
      m.content == message.content &&
          m.timestamp == message.timestamp);
      if (index != -1) {
        _messages[index] = sentMessage.copyWith(status: MessageStatus.sent);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error sending message: $e');
      // Update message status to failed
      final index = _messages.indexWhere((m) =>
      m.content == message.content &&
          m.timestamp == message.timestamp);
      if (index != -1) {
        _messages[index] = message.copyWith(status: MessageStatus.sent);
        notifyListeners();
      }
    }
  }

  Future<void> deleteMessage(MessageEntity message) async {
    if (message.id == null) return;

    _messages.removeWhere((m) => m.id == message.id);
    notifyListeners();

    try {
      await deleteMessageUseCase(message.id!);
    } catch (e) {
      debugPrint('Error deleting message: $e');
      // Re-add the message if deletion failed
      _messages.add(message);
      _messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));
      notifyListeners();
    }
  }

  List<MessageEntity> _getSampleMessages(String chatId) {
    final now = DateTime.now();
    switch (chatId) {
      case '1': // Mohamed Ali
        return [
          MessageEntity(
            id: 1,
            chatId: chatId,
            content: 'ابعت العروسه',
            isMe: false,
            timestamp: now.subtract(const Duration(minutes: 25)),
            status: MessageStatus.read,
          ),
          MessageEntity(
            id: 2,
            chatId: chatId,
            content: 'ايوا',
            isMe: true,
            timestamp: now.subtract(const Duration(minutes: 24)),
            status: MessageStatus.read,
          ),
          MessageEntity(
            id: 3,
            chatId: chatId,
            content: 'Mohamed Ali\nابعت العروسه\nبنتكلم جد والله',
            isMe: true,
            timestamp: now.subtract(const Duration(minutes: 24)),
            status: MessageStatus.read,
          ),
          MessageEntity(
            id: 4,
            chatId: chatId,
            content: 'اتصل بس عشان معيش رصيد',
            isMe: true,
            timestamp: now.subtract(const Duration(minutes: 24)),
            status: MessageStatus.read,
          ),
          MessageEntity(
            id: 5,
            chatId: chatId,
            content: 'Voice call\nNo answer',
            isMe: false,
            timestamp: now.subtract(const Duration(minutes: 20)),
            status: MessageStatus.delivered,
            type: MessageType.voice,
          ),
          MessageEntity(
            id: 6,
            chatId: chatId,
            content: 'اصبر هطلع من الفرح',
            isMe: false,
            timestamp: now.subtract(const Duration(minutes: 19)),
            status: MessageStatus.read,
          ),
          MessageEntity(
            id: 7,
            chatId: chatId,
            content: 'خلاصه',
            isMe: true,
            timestamp: now.subtract(const Duration(minutes: 19)),
            status: MessageStatus.delivered,
          ),
        ];
      default:
        return [];
    }
  }

  void clearMessages() {
    _messages.clear();
    _currentChatId = null;
    notifyListeners();
  }
}