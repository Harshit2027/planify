import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqlHelper {
  static SqlHelper helper = SqlHelper._();

  SqlHelper._();

  String databaseName = 'product';

  Database? db;

  Future<Database?> initializeDatabase() async {
    if (db != null) return db!;

    String databasePath = await getDatabasesPath();

    String path = join(databasePath, databaseName);

    const String sql = '''
      CREATE TABLE todos(
        id INTEGER PRIMARY KEY,
        title TEXT,
        description TEXT,
        price REAL,
        isFavorite INTEGER,
        createdAt TEXT
      )
    ''';

    db = await openDatabase(path, onCreate: (db, version) => db.execute(sql),version: 1);

    return db;
  }
}
