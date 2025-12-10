import 'package:machine_test/data/db/database_helper.dart';
import 'package:machine_test/data/models/user.dart';
import 'package:sqflite/sqflite.dart';

class AuthRepository {
final dbHelper = DatabaseHelper.instance;
Future<int> registerUser(User user) async {
    final db = await dbHelper.database;
    return await db.insert('users', user.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  }
   Future<User?> authenticate(String email, String password) async {
    final db = await dbHelper.database;
    final res = await db.query(
      'users',
      where: 'email=? AND password=?',
      whereArgs: [email, password],
      limit: 1,
    );
    if (res.isNotEmpty) return User.fromMap(res.first);
    return null;
  }
}