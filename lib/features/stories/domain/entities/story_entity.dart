class StoryEntity {
  final int? id;
  final String userId;
  final String userName;
  final String? userAvatar;
  final String content;
  final StoryType type;
  final DateTime timestamp;
  final bool isViewed;
  final Duration duration;

  const StoryEntity({
    this.id,
    required this.userId,
    required this.userName,
    this.userAvatar,
    required this.content,
    this.type = StoryType.image,
    required this.timestamp,
    this.isViewed = false,
    this.duration = const Duration(seconds: 15),
  });

  StoryEntity copyWith({
    int? id,
    String? userId,
    String? userName,
    String? userAvatar,
    String? content,
    StoryType? type,
    DateTime? timestamp,
    bool? isViewed,
    Duration? duration,
  }) {
    return StoryEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      content: content ?? this.content,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      isViewed: isViewed ?? this.isViewed,
      duration: duration ?? this.duration,
    );
  }
}

enum StoryType {
  image,
  video,
  text,
}