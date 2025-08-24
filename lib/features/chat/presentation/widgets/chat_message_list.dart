import 'package:flutter/material.dart';
import '../../domain/entities/message_entity.dart';
import 'chat_date_header.dart';
import 'message_bubble.dart';
import 'animated_message_bubble.dart';

class ChatMessageList extends StatelessWidget {
  final List<MessageEntity> messages;
  final ScrollController scrollController;
  final Function(MessageEntity) onDeleteMessage;

  const ChatMessageList({
    super.key,
    required this.messages,
    required this.scrollController,
    required this.onDeleteMessage,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(8),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        final showDateHeader = index == 0 ||
            !_isSameDay(message.timestamp, messages[index - 1].timestamp);

                            return Column(
                      children: [
                        if (showDateHeader) ChatDateHeader(date: message.timestamp),
                        AnimatedMessageBubble(
                          message: message,
                          onDelete: onDeleteMessage,
                          isNewMessage: index == messages.length - 1, // Mark last message as new
                        ),
                      ],
                    );
      },
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
