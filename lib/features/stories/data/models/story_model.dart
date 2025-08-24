
import '../../domain/entities/story_entity.dart';

class StoryModel extends StoryEntity {
  const StoryModel({
    super.id,
    required super.userId,
    required super.userName,
    super.userAvatar,
    required super.content,
    super.type,
    required super.timestamp,
    super.isViewed,
    super.duration,
  });

  factory StoryModel.fromMap(Map<String, dynamic> map) {
    return StoryModel(
      id: map['id'],
      userId: map['user_id'],
      userName: map['user_name'],
      userAvatar: map['user_avatar'],
      content: map['content'],
      type: StoryType.values[map['type']],
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp']),
      isViewed: map['is_viewed'] == 1,
      duration: Duration(seconds: map['duration']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'user_name': userName,
      'user_avatar': userAvatar,
      'content': content,
      'type': type.index,
      'timestamp': timestamp.millisecondsSinceEpoch,
      'is_viewed': isViewed ? 1 : 0,
      'duration': duration.inSeconds,
    };
  }

  factory StoryModel.fromEntity(StoryEntity entity) {
    return StoryModel(
      id: entity.id,
      userId: entity.userId,
      userName: entity.userName,
      userAvatar: entity.userAvatar,
      content: entity.content,
      type: entity.type,
      timestamp: entity.timestamp,
      isViewed: entity.isViewed,
      duration: entity.duration,
    );
  }

  StoryEntity toEntity() {
    return StoryEntity(
      id: id,
      userId: userId,
      userName: userName,
      userAvatar: userAvatar,
      content: content,
      type: type,
      timestamp: timestamp,
      isViewed: isViewed,
      duration: duration,
    );
  }

  static List<StoryModel> getSampleStories() {
    final now = DateTime.now();
    return [
      StoryModel(
        userId: 'me',
        userName: 'My Status',
        content: 'assets/stories/me010.jpg',
        timestamp: now.subtract(const Duration(hours: 2)),
        isViewed: true,
      ),
      StoryModel(
        userId: '1',
        userName: 'Ziad Taha',
        userAvatar: 'assets/avatars/me010.jpg',
        content: 'assets/stories/me010.jpg',
        timestamp: now.subtract(const Duration(hours: 1)),
        isViewed: false,
      ),
      StoryModel(
        userId: '2',
        userName: 'omar Yasser',
        userAvatar: 'assets/avatars/me010.jpg',
        content: 'assets/stories/me010.jpg',
        timestamp: now.subtract(const Duration(hours: 3)),
        isViewed: true,
      ),
      StoryModel(
        userId: '3',
        userName: 'Shady Ibrahim',
        userAvatar: 'assets/avatars/me010.jpg',
        content: 'assets/stories/me010.jpg',
        timestamp: now.subtract(const Duration(hours: 5)),
        isViewed: false,
      ),
    ];
  }
}