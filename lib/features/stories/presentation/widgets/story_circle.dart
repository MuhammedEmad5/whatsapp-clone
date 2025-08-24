import 'package:flutter/material.dart';
import '../../domain/entities/story_entity.dart';

class StoryCircle extends StatelessWidget {
  final StoryEntity story;
  final double radius;
  final double borderWidth;

  const StoryCircle({
    super.key,
    required this.story,
    this.radius = 30,
    this.borderWidth = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (radius + borderWidth) * 2,
      height: (radius + borderWidth) * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: story.isViewed
            ? null
            : const LinearGradient(
          colors: [
            Color(0xFF25D366),
            Color(0xFF128C7E),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        color: story.isViewed ? Colors.grey : null,
      ),
      child: Padding(
        padding: EdgeInsets.all(borderWidth),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: Colors.grey[300],
          backgroundImage: story.userAvatar != null
              ? AssetImage(story.userAvatar!)
              : null,
          child: story.userAvatar == null
              ? Text(
            story.userName.isNotEmpty
                ? story.userName[0].toUpperCase()
                : '?',
            style: TextStyle(
              fontSize: radius * 0.6,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          )
              : null,
        ),
      ),
    );
  }
}