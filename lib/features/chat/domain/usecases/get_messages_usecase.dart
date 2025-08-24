import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

class GetMessagesUseCase {
  final MessageRepository repository;

  GetMessagesUseCase(this.repository);

  Future<List<MessageEntity>> call(String chatId) async {
    return await repository.getMessages(chatId);
  }
}