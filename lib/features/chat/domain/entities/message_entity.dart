class MessageEntity {
  final int? id;
  final String chatId;
  final String content;
  final bool isMe;
  final DateTime timestamp;
  final MessageType type;
  final MessageStatus status;

  const MessageEntity({
    this.id,
    required this.chatId,
    required this.content,
    required this.isMe,
    required this.timestamp,
    this.type = MessageType.text,
    this.status = MessageStatus.sent,
  });

  MessageEntity copyWith({
    int? id,
    String? chatId,
    String? content,
    bool? isMe,
    DateTime? timestamp,
    MessageType? type,
    MessageStatus? status,
  }) {
    return MessageEntity(
      id: id ?? this.id,
      chatId: chatId ?? this.chatId,
      content: content ?? this.content,
      isMe: isMe ?? this.isMe,
      timestamp: timestamp ?? this.timestamp,
      type: type ?? this.type,
      status: status ?? this.status,
    );
  }
}

enum MessageType {
  text,
  image,
  voice,
  file,
}

enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
}