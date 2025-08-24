import '../../domain/entities/chat_entity.dart';

class ChatModel extends ChatEntity {
  const ChatModel({
    required super.id,
    required super.name,
    super.avatar,
    super.lastMessage,
    super.lastMessageTime,
    super.unreadCount,
    super.isOnline,
    super.isPinned,
    super.isArchived,
  });

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      id: map['id'],
      name: map['name'],
      avatar: map['avatar'],
      lastMessage: map['last_message'],
      lastMessageTime: map['last_message_time'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['last_message_time'])
          : null,
      unreadCount: map['unread_count'] ?? 0,
      isOnline: map['is_online'] == 1,
      isPinned: map['is_pinned'] == 1,
      isArchived: map['is_archived'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'avatar': avatar,
      'last_message': lastMessage,
      'last_message_time': lastMessageTime?.millisecondsSinceEpoch,
      'unread_count': unreadCount,
      'is_online': isOnline ? 1 : 0,
      'is_pinned': isPinned ? 1 : 0,
      'is_archived': isArchived ? 1 : 0,
    };
  }

  factory ChatModel.fromEntity(ChatEntity entity) {
    return ChatModel(
      id: entity.id,
      name: entity.name,
      avatar: entity.avatar,
      lastMessage: entity.lastMessage,
      lastMessageTime: entity.lastMessageTime,
      unreadCount: entity.unreadCount,
      isOnline: entity.isOnline,
      isPinned: entity.isPinned,
      isArchived: entity.isArchived,
    );
  }

  ChatEntity toEntity() {
    return ChatEntity(
      id: id,
      name: name,
      avatar: avatar,
      lastMessage: lastMessage,
      lastMessageTime: lastMessageTime,
      unreadCount: unreadCount,
      isOnline: isOnline,
      isPinned: isPinned,
      isArchived: isArchived,
    );
  }

  static List<ChatModel> getSampleChats() {
    final now = DateTime.now();
    return [
      // Me010 (You) entry
      ChatModel(
        id: 'me010',
        name: 'mohamed emad (You)',
        avatar: 'assets/images/me010.jpg',
        lastMessage: 'projects_status.pdf (1 page)',
        lastMessageTime: DateTime(now.year, now.month, now.day, 19, 58), // 7:58 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '1',
        name: 'Mohamed Ali',
        avatar: 'assets/images/mohamed_ali.jpg',
        lastMessage: 'خلاص',
        lastMessageTime: DateTime(now.year, now.month, now.day, 23, 41), // 11:41 PM
        unreadCount: 0,
        isOnline: true,
      ),
      ChatModel(
        id: '2',
        name: '+20 11 59173445',
        avatar: 'assets/images/me010.jpg',
        lastMessage: 'تمم',
        lastMessageTime: DateTime(now.year, now.month, now.day, 23, 40), // 11:40 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '3',
        name: 'Mina',
        avatar: 'assets/images/mohamed_ali.jpg',
        lastMessage: '🎤 0:06',
        lastMessageTime: DateTime(now.year, now.month, now.day, 23, 23), // 11:23 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '4',
        name: 'Osama ali',
        avatar: 'assets/images/me010.jpg',
        lastMessage: 'انا هفقد اخلص شوية شغل ع ما نيجي',
        lastMessageTime: DateTime(now.year, now.month, now.day, 22, 45), // 10:45 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '5',
        name: 'mohamed alaa',
        avatar: 'assets/images/mohamed_ali.jpg',
        lastMessage: 'من بدري',
        lastMessageTime: DateTime(now.year, now.month, now.day, 21, 30), // 9:30 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '6',
        name: 'alaa magdy',
        avatar: 'assets/images/mohamed_ali.jpg',
        lastMessage: '🎤 0:015',
        lastMessageTime: DateTime(now.year, now.month, now.day, 23, 23), // 11:23 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '7',
        name: 'ahmed alaa',
        avatar: 'assets/images/me010.jpg',
        lastMessage: 'i need another bag',
        lastMessageTime: DateTime(now.year, now.month, now.day, 22, 45), // 10:45 PM
        unreadCount: 0,
        isOnline: false,
      ),
      ChatModel(
        id: '8',
        name: 'emad hegab',
        avatar: 'assets/images/mohamed_ali.jpg',
        lastMessage: 'la mesh',
        lastMessageTime: DateTime(now.year, now.month, now.day, 18, 30), // 9:30 PM
        unreadCount: 0,
        isOnline: false,
      ),
    ];
  }
}