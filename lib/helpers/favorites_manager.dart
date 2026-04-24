import 'package:flutter/material.dart';

class FavoritesManager {
  // Этот список хранит товары
  static final List<Map<String, dynamic>> _items = [];

  // А это специальный маяк, который уведомляет экраны об изменениях
  static final ValueNotifier<List<Map<String, dynamic>>> notifier =
      ValueNotifier([]);

  static List<Map<String, dynamic>> get items => List.unmodifiable(_items);

  static void add(Map<String, dynamic> product) {
    if (!_items.any((item) => item['id'] == product['id'])) {
      _items.add(product);
      notifier.value = List.from(_items); // Маяк подает сигнал
    }
  }

  static void remove(String id) {
    _items.removeWhere((item) => item['id'] == id);
    notifier.value = List.from(_items); // Маяк подает сигнал
  }
}
