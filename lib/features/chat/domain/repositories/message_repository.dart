import '../entities/message_entity.dart';

abstract class MessageRepository {
  Future<List<MessageEntity>> getMessages(String chatId);
  Future<MessageEntity> sendMessage(MessageEntity message);
  Future<void> deleteMessage(int messageId);
}