import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../home/domain/entities/chat_entity.dart';
import '../providers/chat_providers.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/chat_empty_state.dart';
import '../widgets/chat_message_list.dart';
import '../widgets/message_input.dart';

class ChatPage extends StatefulWidget {
  final ChatEntity chat;

  const ChatPage({super.key, required this.chat});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ChatProvider>().loadMessages(widget.chat.id);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ChatAppBar(chat: widget.chat),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/background.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Theme.of(context).brightness == Brightness.dark
                  ? Colors.black.withOpacity(0.8)
                  : Colors.white.withOpacity(0.8),
              BlendMode.overlay,
            ),
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Consumer<ChatProvider>(
                builder: (context, chatProvider, child) {
                  if (chatProvider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final messages = chatProvider.messages;
                  if (messages.isEmpty) {
                    return const ChatEmptyState();
                  }

                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _scrollToBottom();
                  });

                  return ChatMessageList(
                    messages: messages,
                    scrollController: _scrollController,
                    onDeleteMessage: (message) {
                      chatProvider.deleteMessage(message);
                    },
                  );
                },
              ),
            ),
            MessageInput(
              onSendMessage: (message) async {
                await context.read<ChatProvider>().sendMessage(message);
                _scrollToBottom();
              },
            ),
          ],
        ),
      ),
    );
  }
}