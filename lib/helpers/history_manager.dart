import 'package:flutter/material.dart';

class HistoryManager {
  // Список всех товаров в истории
  static final List<Map<String, dynamic>> _items = [];

  // Уведомлятор, который сообщает экранам, что список изменился
  static final ValueNotifier<List<Map<String, dynamic>>> notifier =
      ValueNotifier<List<Map<String, dynamic>>>([]);

  static List<Map<String, dynamic>> get items => _items;

  // Метод добавления в историю
  static void addToHistory(Map<String, dynamic> product) {
    // Проверяем, нет ли уже такого товара, чтобы не дублировать
    if (!_items.any((item) => item['id'] == product['id'])) {
      _items.insert(0, product); // Добавляем в начало списка
      notifier.value = List.from(_items); // Обновляем уведомлятор
    }
  }

  // ТОТ САМЫЙ МЕТОД REMOVE, КОТОРОГО НЕ ХВАТАЛО:
  static void remove(String id) {
    _items.removeWhere((item) => item['id'] == id);
    notifier.value =
        List.from(_items); // Обновляем список, чтобы кнопка сработала мгновенно
  }

  // Очистка всей истории (если понадобится)
  static void clearHistory() {
    _items.clear();
    notifier.value = List.from(_items);
  }
}
