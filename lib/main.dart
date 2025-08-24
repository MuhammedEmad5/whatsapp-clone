import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/home/presentation/providers/home_providers.dart';
import 'features/chat/presentation/providers/chat_providers.dart';
import 'features/stories/presentation/providers/stories_providers.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/chat/data/datasources/message_local_datasource.dart';
import 'features/chat/data/repositories/message_repository_impl.dart';
import 'features/chat/domain/usecases/get_messages_usecase.dart';
import 'features/chat/domain/usecases/send_message_usecase.dart';
import 'features/chat/domain/usecases/delete_message_usecase.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => StoriesProvider()),
        ChangeNotifierProvider(
          create: (_) {
            final dataSource = MessageLocalDataSourceImpl();
            final repository = MessageRepositoryImpl(localDataSource: dataSource);
            return ChatProvider(
              getMessagesUseCase: GetMessagesUseCase(repository),
              sendMessageUseCase: SendMessageUseCase(repository),
              deleteMessageUseCase: DeleteMessageUseCase(repository),
            );
          },
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'WhatsApp Clone',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}