import 'package:flutter/material.dart';
import '../../features/home/domain/entities/chat_entity.dart';
import '../../features/chat/presentation/pages/chat_page.dart';
import 'animations.dart';

class ChatPageRoute extends PageRouteBuilder {
  final ChatEntity chat;

  ChatPageRoute({required this.chat})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => ChatPage(chat: chat),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            var slideAnimation = Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: AppAnimations.smooth,
            ));

            var fadeAnimation = Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: AppAnimations.fade,
            ));

            return SlideTransition(
              position: slideAnimation,
              child: FadeTransition(
                opacity: fadeAnimation,
                child: child,
              ),
            );
          },
          transitionDuration: AppAnimations.normal,
          reverseTransitionDuration: AppAnimations.fast,
        );
}
