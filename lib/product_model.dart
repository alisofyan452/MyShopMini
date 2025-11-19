import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => List.unmodifiable(_items);

  int get totalItems =>
      _items.fold(0, (sum, item) => sum + (item['qty'] as int));

  void add(Map<String, dynamic> product, int qty) {
    final index = _items.indexWhere((item) => item['name'] == product['name']);

    if (index != -1) {
      _items[index]['qty'] = (_items[index]['qty'] as int) + qty;
    } else {
      _items.add({
        'name': product['name'],
        'icon': product['icon'],
        'price': product['price'],
        'qty': qty,
      });
    }

    notifyListeners();
  }

  void addQty(int index) {
    _items[index]['qty'] = (_items[index]['qty'] as int) + 1;
    notifyListeners();
  }

  void reduceQty(int index) {
    if ((_items[index]['qty'] as int) > 1) {
      _items[index]['qty'] = (_items[index]['qty'] as int) - 1;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  int getTotalPrice() {
    int total = 0;

    for (var p in _items) {
      final harga = int.parse(
        (p['price'] as String).replaceAll(RegExp(r'[^0-9]'), ''),
      );

      total += harga * (p['qty'] as int);
    }

    return total;
  }
}
