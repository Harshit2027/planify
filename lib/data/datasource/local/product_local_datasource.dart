import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:planify/data/models/product_model.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static DatabaseService instance = DatabaseService._();

  DatabaseService._();

  String databaseName = 'product';
  static const String tableName = 'product_table';

  Database? db;

  Future<Database> initializeDatabase() async {
    if (db != null) return db!;

    String databasePath = await getDatabasesPath();

    String path = join(databasePath, databaseName);

    const String sql =
        '''
      CREATE TABLE $tableName(
        id INTEGER PRIMARY KEY,
        title TEXT,
        description TEXT,
        price REAL,
        rating REAL,
        isFavorite INTEGER,
        thumbnail TEXT,
        createdAt TEXT
      )
    ''';

    db = await openDatabase(path, onCreate: (db, version) => db.execute(sql), version: 1);

    return db!;
  }

  Future<List<ProductModel>> getProductList() async {
    var database = await DatabaseService.instance.initializeDatabase();
    // String query='SELECT * FROM $tableName';
    var localProductList = await database.query(tableName);
    List<ProductModel> productList = localProductList.map((e) => ProductModel.fromJson(e)).toList();
    return productList;
  }

  Future<ProductModel> getProduct(String id) async {
    var database = await DatabaseService.instance.initializeDatabase();
    var localProductList = await database.query(tableName, where: 'id=?', whereArgs: [id], distinct: true, limit: 1);
    return ProductModel.fromJson(localProductList.first);
  }

  Future<int> updateProduct(ProductModel productModel) async {
    var database = await DatabaseService.instance.initializeDatabase();
    var isUpdated = await database.update(tableName, productModel.toJson(), where: 'id=?', whereArgs: [productModel.id]);
    return isUpdated;
  }

  Future<void> insertProductList(List<ProductModel> productList) async {
    var database = await DatabaseService.instance.initializeDatabase();
    for (ProductModel productModel in productList) {
      await database.insert(tableName, productModel.toJson(),conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  Future<void> deleteDB() async {
    var database = await DatabaseService.instance.initializeDatabase();
    await database.delete(tableName);
  }
}
