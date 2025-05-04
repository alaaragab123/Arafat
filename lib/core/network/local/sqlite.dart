import 'dart:async';
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:arafat/UI/view/subproduct/subproduct.dart';
import 'package:arafat/core/model/product_local_lite.dart';
import 'package:arafat/core/model/catageory_model.dart';

class SQLiteDbProvider {
  // SQLiteDbProvider._();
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
    return await openDatabase(path, version: 1, onOpen: (db) {},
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
          "time TexT,"
          "count INTEGER"
          ")");
    });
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
    return products;
  }

  Future getProductById(int id) async {
    print(id);
    print(".....");
    final db = await database;
    var result = await db!.query(
      "Product",
      where: "idApi = ${id.toString()}",
    );

    if (result.isNotEmpty) {
      print(result);
      result.forEach((element) {

        ff.f = Product.fromMap(element);
      });
      print("ggg");
print(ff.f!.id);
      return 200;
    } else {
      print("ffff");

//      print(ff.f!.id);
      return 0;
    }
  }

  insert(Product product) async {
    final db = await database;
    var maxIdResult =
        await db!.rawQuery("SELECT MAX(id)+1 as last_inserted_id FROM Product");
    var id = maxIdResult.first["last_inserted_id"];
    var result = await db.rawInsert(
        "INSERT Into Product (id, name, description, price,unit ,idProduct , priceList,idApi, image,quantity,time,count)"
        " VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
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
          product.count
        ]);
    print("Esraa Esraa");
    print(result);
    return result;
  }

  update(Product product) async {
    final db = await database;
    /*  var result = await db!.update(
        "Product", product.toMap(), where: "id = ?", whereArgs: [product.id]
    );*/
    print("fffr");
    print(product.idApi);
    var result = await db!.update(
      "Product", product.toMap(),
      where: "idApi = ${product.idApi}", //whereArgs: [product.id]
    );
    return result;
  }

  delete(int id) async {
    final db = await database;
    db!.delete("Product", where: "id = ?", whereArgs: [id]);
  }

  deleteAll() async {
    final db = await database;
    db!.delete("Product");
  }
}
