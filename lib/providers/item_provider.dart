import 'package:flutter/material.dart';
import 'package:machine_test/data/models/item.dart';
import 'package:machine_test/data/repositories/item_repositories.dart';

class ItemProvider extends ChangeNotifier {
  final ItemRepository _repo = ItemRepository();
  List<ItemModel> _items = [];
  bool _loading = false;

  List<ItemModel> get items => _items;
  bool get loading => _loading;

  Future<void> fetchItems() async {
    _loading = true; notifyListeners();
    _items = await _repo.getAll();
    _loading = false; notifyListeners();
  }

  Future<void> addItem(ItemModel item) async {
    await _repo.insert(item);
    await fetchItems();
  }

  Future<void> updateItem(ItemModel item) async {
    await _repo.update(item);
    await fetchItems();
  }

  Future<void> deleteItem(int id) async {
    await _repo.delete(id);
    await fetchItems();
  }
}
