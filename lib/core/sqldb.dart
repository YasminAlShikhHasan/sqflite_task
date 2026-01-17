import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Sqldb {
  static final Sqldb _instance = Sqldb._internal();
  factory Sqldb() => _instance;
  Sqldb._internal();
  static Database? _db;

  Future<Database?> get database async {
    if (_db == null) {
      _db = await initalDb();
      return _db;
    } else {
      return _db;
    }
  }

  Future<Database> initalDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'dataBase.db');

    Database mydb = await openDatabase(
      path,
      onCreate: _onCreate,
      version: 1,
      onUpgrade: _onUpgrade,
    );
    return mydb;
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 1) {
      await db.execute("DROP TABLE IF EXISTS products");
       await _onCreate(db, newVersion);
    }
    print("onUpgrade==========================");
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
CREATE TABLE "products"(
id INTEGER  NOT NULL PRIMARY KEY AUTOINCREMENT,
productName TEXT NOT  NULL,
quantity INTEGER NOT NULL
)
''');
    print('create>>>>>>>>>>>>>>>>>>>');
  }
   Future<int> creatProduct(String productName, int quantity) async {
    final db = await database;
    return await db!.insert("products", {
      'productName': productName,
      'quantity': quantity
    }, conflictAlgorithm: ConflictAlgorithm.fail);
  }

  readData(String sql) async {
    Database? mydb = await database;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }

  insertData(String sql) async {
    Database? mydb = await database;
    int response = await mydb!.rawInsert(sql);
    return response;
  }

  updateData(String sql) async {
    Database? mydb = await database;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }

  deleteData(String sql) async {
    Database? mydb = await database;
    int response = await mydb!.rawDelete(sql);
    return response;
  }
}
