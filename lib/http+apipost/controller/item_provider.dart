import 'package:flutter/material.dart';
import '../model/item_model.dart';
import '../service/item_service.dart';

class ItemProvider extends ChangeNotifier {
  final ItemService _service = ItemService();

  List<Items> _items = [];

  List<Items> get items => _items;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void>  fetchItems() async {
    _isLoading = true;
    notifyListeners();

    try {
      _items = await _service.getItems();
    } catch (e) {
      debugPrint(e.toString());
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addItem(Items item) async {
    try {
      final newItem = await _service.createItem(item);
      _items.add(newItem);
      notifyListeners();
      await fetchItems();
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
