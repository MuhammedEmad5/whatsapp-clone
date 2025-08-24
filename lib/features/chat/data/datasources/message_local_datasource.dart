import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/message_model.dart';

abstract class MessageLocalDataSource {
  Future<List<MessageModel>> getMessages(String chatId);
  Future<MessageModel> addMessage(MessageModel message);
  Future<void> deleteMessage(int messageId);
  Future<void> updateMessage(MessageModel message);
}

class MessageLocalDataSourceImpl implements MessageLocalDataSource {
  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConstants.databaseName);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${AppConstants.messagesTable} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        chat_id TEXT NOT NULL,
        content TEXT NOT NULL,
        is_me INTEGER NOT NULL,
        timestamp INTEGER NOT NULL,
        type INTEGER NOT NULL DEFAULT 0,
        status INTEGER NOT NULL DEFAULT 1
      )
    ''');
  }

  @override
  Future<List<MessageModel>> getMessages(String chatId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      AppConstants.messagesTable,
      where: 'chat_id = ?',
      whereArgs: [chatId],
      orderBy: 'timestamp ASC',
    );

    return List.generate(maps.length, (i) => MessageModel.fromMap(maps[i]));
  }

  @override
  Future<MessageModel> addMessage(MessageModel message) async {
    final db = await database;
    final id = await db.insert(
      AppConstants.messagesTable,
      message.toMap()..remove('id'),
    );

    return message.copyWith(id: id) as MessageModel;
  }

  @override
  Future<void> deleteMessage(int messageId) async {
    final db = await database;
    await db.delete(
      AppConstants.messagesTable,
      where: 'id = ?',
      whereArgs: [messageId],
    );
  }

  @override
  Future<void> updateMessage(MessageModel message) async {
    final db = await database;
    await db.update(
      AppConstants.messagesTable,
      message.toMap(),
      where: 'id = ?',
      whereArgs: [message.id],
    );
  }
}