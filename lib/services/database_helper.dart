import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('FDTP.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    var databasesPath = await getDatabasesPath();
    var path = await join(databasesPath, filePath);
    
    //await deleteDatabase(path); // Décommenter pour réinitialiser la DB

    Database database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Créer la table book avec userEmail pour la relation User-Book
        await db.execute(
          "CREATE TABLE IF NOT EXISTS book("
          "id INTEGER PRIMARY KEY AUTOINCREMENT,"
          "name TEXT,"
          "price INTEGER,"
          "image TEXT,"
          "userEmail TEXT"
          ")",
        );
      },
    );

    return database;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

