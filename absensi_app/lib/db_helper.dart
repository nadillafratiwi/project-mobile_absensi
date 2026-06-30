import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  initDB() async {
    String path = join(await getDatabasesPath(), "absensi.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT,
            password TEXT
          )
        ''');
      },
    );
  }

  Future<int> register(String u, String p) async {
    final dbClient = await db;
    return dbClient.insert("users", {
      "username": u,
      "password": p,
    });
  }

  Future<bool> checkLogin(String u, String p) async {
    final dbClient = await db;

    var res = await dbClient.rawQuery(
      "SELECT * FROM users WHERE username='$u' AND password='$p'"
    );

    return res.isNotEmpty;
  }
}