import '../entities/message_entity.dart';
import '../repositories/message_repository.dart';

class SendMessageUseCase {
  final MessageRepository repository;

  SendMessageUseCase(this.repository);

  Future<MessageEntity> call(MessageEntity message) async {
    return await repository.sendMessage(message);
  }
}