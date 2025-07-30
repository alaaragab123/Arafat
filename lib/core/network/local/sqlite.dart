import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:arafat/UI/view/subproduct/subproduct.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/model/catageory_model.dart';

class SQLiteDbProvider {
  static final SQLiteDbProvider db = SQLiteDbProvider();
  static Database? _database;

  Future<Database?> get database async {
    if (_database != null) return _database;
    _database = await initDB();
    return _database;
  }

  initDB() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, "ProductDB.db");
    return await openDatabase(
      path,
      version: 2, // زودنا رقم النسخة علشان التعديل يشتغل
      onOpen: (db) {},
      onCreate: (Database db, int version) async {
        await db.execute("CREATE TABLE Product ("
            "id INTEGER PRIMARY KEY,"
            "name TEXT,"
            "description TEXT,"
            "price NUMERIC,"
            "unit INTEGER,"
            "idProduct INTEGER,"
            "priceList NUMERIC,"
            "idApi INTEGER,"
            "image TEXT,"
            "quantity TEXT,"
            "time TEXT,"
            "count INTEGER,"
            "discount NUMERIC"
            ")");
      },
      onUpgrade: (Database db, int oldVersion, int newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE Product ADD COLUMN discount NUMERIC");
        }
      },
    );
  }

  Future<List<Product>> getAllProducts() async {
    final db = await database;
    List<Map> results = await db!
        .query("Product", columns: Product.columns, orderBy: "time ASC");
    List<Product> products = [];
    results.forEach((element) {
      Product product = Product.fromMap(element);
      print("fff");
      print(product.idApi);
      products.add(product);
    });
    debugPrint("list of products: $products");

    return products;
  }

  Future<Product?> getProductById(int id) async {
    print(id);
    print("..... $id");
    final db = await database;
    var result = await db!.query(
      "Product",
      where: "idProduct = ${id.toString()}",
    );
    debugPrint("product by id $id: $result");
    if (result.isNotEmpty) {
      return Product.fromMap(result.first);
    } else {
      print("ffff");
      return null;
    }
  }

  insert(Product product) async {
    final db = await database;
    var maxIdResult =
    await db!.rawQuery("SELECT MAX(id)+1 as last_inserted_id FROM Product");
    var id = maxIdResult.first["last_inserted_id"];
    var result = await db.rawInsert(
        "INSERT Into Product (id, name, description, price, unit, idProduct, priceList, idApi, image, quantity, time, count, discount)"
            " VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
        [
          id,
          product.name,
          product.description,
          product.price,
          product.unit,
          product.idProduct,
          product.listPrice,
          product.idApi,
          product.image,
          product.quantity,
          product.time,
          product.count,
          product.discount ?? 0, // تأكد إنه موجود
        ]);
    print("Esraa Esraa");
    print(result);
    return result;
  }

  update(Product product) async {
    final db = await database;
    print("fffr");
    print(product.idApi);
    var result = await db!.update(
      "Product",
      product.toMap(),
      where: "idProduct = ${product.idProduct}",
    );
    return result;
  }

  delete(int id) async {
    final db = await database;
    int noOfRowsAffected =
    await db!.delete("Product", where: "idProduct = ?", whereArgs: [id]);
    debugPrint(
        "delete product from sqlite where id = $id, and the number of rows affected: $noOfRowsAffected");
  }

  deleteAll() async {
    final db = await database;
    db!.delete("Product");
  }
}
