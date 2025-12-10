import 'package:machine_test/data/db/database_helper.dart';
import 'package:machine_test/data/models/item.dart';

class ItemRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<List<ItemModel>> getAll() async {
    final db = await dbHelper.database;
    final maps = await db.query('items', orderBy: 'created_at DESC');
    return maps.map((m) => ItemModel.fromMap(m)).toList();
    }

  Future<int> insert(ItemModel item) async {
    final db = await dbHelper.database;
    return await db.insert('items', item.toMap());
  }

  Future<int> update(ItemModel item) async {
    final db = await dbHelper.database;
    return await db.update('items', item.toMap(), where: 'id=?', whereArgs: [item.id]);
  }

  Future<int> delete(int id) async {
    final db = await dbHelper.database;
    return await db.delete('items', where: 'id=?', whereArgs: [id]);
  }
}
