import 'package:expensetracker/model/expense_model/tracker_model.dart';
import 'package:expensetracker/model/expense_model/user_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class DatabaseHelper {
  late Database database;
  Future<void> initdb() async {
    database = await openDatabase(
      join(await getDatabasesPath(), "user.db"),
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "CREATE TABLE EXPENSE(ID INTEGER PRIMARY KEY AUTOINCREMENT,TITLE TEXT,DISCRIPTION TEXT,AMOUNT INT,TYPE TEXT)",
        );
        db.execute(
          "CREATE TABLE USER(ID INTEGER PRIMARY KEY AUTOINCREMENT,NAME TEXT,BALANCE INT,INCOME INT)",
        );
      },
    );
  }

  Future<int> insertuser(TrackerModel user) async {
    await initdb();
    return await database.insert("EXPENSE", user.tomap());
  }

  Future<int> insertloginuser(UserModel user) async {
    await initdb();
    return await database.insert("USER", user.tomap());
  }

  Future<int> updateuser(UserModel user) async {
    await initdb();
    return await database.update(
      "USER",
      user.tomap(),
      where: "ID = ?",
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(int id) async {
    await initdb();
    return await database.delete("EXPENSE", where: "ID=?", whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getAll() async {
    await initdb();
    return await database.query("EXPENSE");
  }

  Future<List<Map<String, dynamic>>> getAlluser() async {
    await initdb();
    return await database.query("USER");
  }

  Future<int> getTotalByType(String type) async {
    await initdb();
    final result = await database.rawQuery(
      "SELECT SUM(AMOUNT) as TOTAL FROM EXPENSE WHERE TYPE = ?",
      [type],
    );
    return result.first["TOTAL"] == null ? 0 : result.first["TOTAL"] as int;
  }

  Future<int> getUserBalance() async {
    await initdb();
    final result = await database.query("USER", limit: 1); // only one user
    if (result.isNotEmpty) {
      return result.first["BALANCE"] as int;
    }
    return 0; // default if not found
  }
}
