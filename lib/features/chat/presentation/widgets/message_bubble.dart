import 'package:flutter/material.dart';
import '../../domain/entities/message_entity.dart';
import 'message_options_dialog.dart';
import 'voice_message_widget.dart';
import 'message_info_widget.dart';

class MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final Function(MessageEntity) onDelete;

  const MessageBubble({
    super.key,
    required this.message,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isMe = message.isMe;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) const SizedBox(width: 40),
          Flexible(
            child: GestureDetector(
              onLongPress: () => _showMessageOptions(context),
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.8,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: _getMessageColor(isMe, isDark),
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(12),
                    topRight: const Radius.circular(12),
                    bottomLeft: Radius.circular(isMe ? 12 : 4),
                    bottomRight: Radius.circular(isMe ? 4 : 12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (message.type == MessageType.voice)
                      const VoiceMessageWidget()
                    else
                      _buildTextMessage(isMe, isDark),
                    const SizedBox(height: 4),
                    MessageInfoWidget(
                      message: message,
                      isMe: isMe,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isMe) const SizedBox(width: 40),
        ],
      ),
    );
  }

  Color _getMessageColor(bool isMe, bool isDark) {
    if (isMe) {
      return isDark ? const Color(0xFF005C4B) : const Color(0xFFDCF8C6);
    } else {
      return isDark ? const Color(0xFF0B1014) : Colors.white;
    }
  }

  Widget _buildTextMessage(bool isMe, bool isDark) {
    return Text(
      message.content,
      style: TextStyle(
        fontSize: 16,
        color: isDark
            ? Colors.white
            : (isMe ? Colors.black87 : Colors.black87),
      ),
    );
  }

  void _showMessageOptions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => MessageOptionsDialog(
        message: message,
        onDelete: () => onDelete(message),
      ),
    );
  }
}