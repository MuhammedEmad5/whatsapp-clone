import '../../domain/entities/message_entity.dart';

class MessageModel extends MessageEntity {
  const MessageModel({
    super.id,
    required super.chatId,
    required super.content,
    required super.isMe,
    required super.timestamp,
    super.type,
    super.status,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'],
      chatId: map['chat_id'],
      content: map['content'],
      isMe: map['is_me'] == 1,
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      type: MessageType.values[map['type']],
      status: MessageStatus.values[map['status']],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'chat_id': chatId,
      'content': content,
      'is_me': isMe ? 1 : 0,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'type': type.index,
      'status': status.index,
    };
  }

  factory MessageModel.fromEntity(MessageEntity entity) {
    return MessageModel(
      id: entity.id,
      chatId: entity.chatId,
      content: entity.content,
      isMe: entity.isMe,
      timestamp: entity.timestamp,
      type: entity.type,
      status: entity.status,
    );
  }

  MessageEntity toEntity() {
    return MessageEntity(
      id: id,
      chatId: chatId,
      content: content,
      isMe: isMe,
      timestamp: timestamp,
      type: type,
      status: status,
    );
  }
}