// cart_model.dart
import 'package:flutter/material.dart';

class CartModel extends ChangeNotifier {
  final List<Map<String, dynamic>> items = [];

  bool selectAll = false;

  /// item qty
  void addItem(Map<String, dynamic> product, [int qty = 1]) {
    final int price = _toInt(product['price']);
    final String name = product['name']?.toString() ?? 'Produk';

    final index = items.indexWhere((p) => p['name'] == name);
    if (index != -1) {
      items[index]['qty'] = (items[index]['qty'] as int) + qty;
    } else {
      items.add({
        'name': name,
        'price': price,
        'image': product['image'],
        'icon': product['icon'],
        'qty': qty,
        'selected': false,
      });
    }
    _updateSelectAllState();
    notifyListeners();
  }

  void addQty(int index) {
    if (index >= 0 && index < items.length) {
      items[index]['qty'] = (items[index]['qty'] as int) + 1;
      notifyListeners();
    }
  }

  bool isEditing = false;

  void toggleEdit() {
    isEditing = !isEditing;
    notifyListeners();
  }

  void removeItem(int index) {
    items.removeAt(index);
    notifyListeners();
  }

  void reduceQty(int index) {
    if (index >= 0 && index < items.length) {
      final current = items[index]['qty'] as int;
      if (current > 1) {
        items[index]['qty'] = current - 1;
        notifyListeners();
      }
    }
  }

  void toggleItem(int index) {
    if (index >= 0 && index < items.length) {
      items[index]['selected'] = !(items[index]['selected'] as bool);
      _updateSelectAllState();
      notifyListeners();
    }
  }

  void toggleSelectAll(bool value) {
    selectAll = value;
    for (var it in items) {
      it['selected'] = value;
    }
    notifyListeners();
  }

  int getSelectedTotal() {
    var total = 0;
    for (var it in items) {
      if (it['selected'] == true) {
        total += (it['price'] as int) * (it['qty'] as int);
      }
    }
    return total;
  }

  int get totalItems {
    return items.fold(0, (sum, it) => sum + (it['qty'] as int));
  }

  void clear() {
    items.clear();
    selectAll = false;
    notifyListeners();
  }

  void clearSelected() {
    items.removeWhere((item) => item["selected"] == true);
    selectAll = false;
    notifyListeners();
  }

  int _toInt(dynamic v) {
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) {
      final cleaned = v.replaceAll(RegExp(r'[^0-9]'), '');
      if (cleaned.isEmpty) return 0;
      return int.tryParse(cleaned) ?? 0;
    }
    return 0;
  }

  void _updateSelectAllState() {
    if (items.isEmpty) {
      selectAll = false;
    } else {
      selectAll = items.every((p) => p['selected'] == true);
    }
  }
}
