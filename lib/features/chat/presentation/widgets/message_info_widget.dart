import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/message_entity.dart';

class MessageInfoWidget extends StatelessWidget {
  final MessageEntity message;
  final bool isMe;

  const MessageInfoWidget({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          DateFormat('HH:mm').format(message.timestamp),
          style: TextStyle(
            fontSize: 11,
            color: isMe ? Colors.black54 : Colors.grey[600],
          ),
        ),
        if (isMe) ...[
          const SizedBox(width: 4),
          Icon(
            _getStatusIcon(message.status),
            size: 14,
            color: _getStatusColor(message.status),
          ),
        ],
      ],
    );
  }

  IconData _getStatusIcon(MessageStatus status) {
    switch (status) {
      case MessageStatus.sending:
        return Icons.access_time;
      case MessageStatus.sent:
        return Icons.done;
      case MessageStatus.delivered:
        return Icons.done_all;
      case MessageStatus.read:
        return Icons.done_all;
    }
  }

  Color _getStatusColor(MessageStatus status) {
    switch (status) {
      case MessageStatus.sending:
        return Colors.grey[600]!;
      case MessageStatus.sent:
        return Colors.grey[600]!;
      case MessageStatus.delivered:
        return Colors.grey[600]!;
      case MessageStatus.read:
        return Colors.blue;
    }
  }
}
