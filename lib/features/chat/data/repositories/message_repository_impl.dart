import '../../domain/entities/message_entity.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/message_local_datasource.dart';
import '../models/message_model.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageLocalDataSource localDataSource;

  MessageRepositoryImpl({required this.localDataSource});

  @override
  Future<List<MessageEntity>> getMessages(String chatId) async {
    final messages = await localDataSource.getMessages(chatId);
    return messages.map((model) => model.toEntity()).toList();
  }

  @override
  Future<MessageEntity> sendMessage(MessageEntity message) async {
    final messageModel = MessageModel.fromEntity(message);
    final savedMessage = await localDataSource.addMessage(messageModel);
    return savedMessage.toEntity();
  }

  @override
  Future<void> deleteMessage(int messageId) async {
    await localDataSource.deleteMessage(messageId);
  }
}