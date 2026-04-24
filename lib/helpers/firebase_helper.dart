// Firebase Helper Functions для работы с Firestore
// Добавьте этот файл в lib/helpers/firebase_helper.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseHelper {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========== Избранное (Favorites) ==========

  /// Добавить товар в избранное (сохраняет полные данные товара)
  static Future<void> addToFavorites(
    String productId, {
    Map<String, dynamic>? productData,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    final favoriteData = productData ?? {};
    favoriteData['id'] = productId;
    favoriteData['addedAt'] = FieldValue.serverTimestamp();

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(productId)
        .set(favoriteData, SetOptions(merge: true));
  }

  /// Удалить товар из избранного
  static Future<void> removeFromFavorites(String productId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(productId)
        .delete();
  }

  /// Получить список избранного
  static Stream<QuerySnapshot> getFavoritesStream() {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .snapshots();
  }

  /// Проверить есть ли товар в избранном
  static Future<bool> isFavorited(String productId) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return false;

    final doc = await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(productId)
        .get();

    return doc.exists;
  }

  // ========== Профиль (Profile) ==========

  /// Получить данные профиля пользователя
  static Future<DocumentSnapshot> getUserProfile() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    return _firestore.collection('users').doc(userId).get();
  }

  /// Обновить данные профиля
  static Future<void> updateUserProfile({
    required String name,
    required String email,
    String? phoneNumber,
    String? address,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    await _firestore.collection('users').doc(userId).set({
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'address': address,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Stream профиля для real-time обновлений
  static Stream<DocumentSnapshot> getUserProfileStream() {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    return _firestore.collection('users').doc(userId).snapshots();
  }

  // ========== Товары (Products) ==========

  /// Получить все товары с пагинацией
  static Stream<QuerySnapshot> getProductsStream({
    String? category,
    int limit = 20,
  }) {
    Query query = _firestore.collection('products').limit(limit);

    if (category != null) {
      query = query.where('category', isEqualTo: category);
    }

    return query.snapshots();
  }

  /// Найти товары по названию
  static Future<QuerySnapshot> searchProducts(String searchTerm) async {
    return _firestore
        .collection('products')
        .where('name', isGreaterThanOrEqualTo: searchTerm)
        .where('name', isLessThan: '${searchTerm}z')
        .get();
  }

  /// Получить детали товара
  static Future<DocumentSnapshot> getProduct(String productId) async {
    return _firestore.collection('products').doc(productId).get();
  }

  // ========== Заказы (Orders) ==========

  /// Создать новый заказ
  static Future<String> createOrder({
    required List<Map<String, dynamic>> products,
    required double totalPrice,
  }) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    final ordersRef = _firestore.collection('orders');
    final newOrder = await ordersRef.add({
      'userId': userId,
      'products': products,
      'totalPrice': totalPrice,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return newOrder.id;
  }

  /// Получить заказы пользователя
  static Stream<QuerySnapshot> getUserOrdersStream() {
    final userId = _auth.currentUser?.uid;
    if (userId == null) throw Exception('User not authenticated');

    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// Получить детали заказа
  static Future<DocumentSnapshot> getOrder(String orderId) async {
    return _firestore.collection('orders').doc(orderId).get();
  }

  // ========== Аутентификация ==========

  /// Проверить авторизован ли пользователь
  static bool isUserAuthenticated() {
    return _auth.currentUser != null;
  }

  /// Получить текущего пользователя
  static User? getCurrentUser() {
    return _auth.currentUser;
  }

  /// Stream текущего пользователя
  static Stream<User?> getUserStream() {
    return _auth.authStateChanges();
  }
}
