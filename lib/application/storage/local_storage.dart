import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalStorage {
  static Database? _database;
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), 'shopping.db');
    final database = openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          create table categories(id integer  AUTOINCREMENT,category_name text)
          ''');
        db.execute('''
          create table products(id integer primary key AUTOINCREMENT,
          product_name text,
          price integer,category_id integer,foreign key(category_id) references categories(id))
          ''');
      },
    );
    return database;
  }
}
