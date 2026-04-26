import 'dart:developer' as developer;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Геттер для UID
  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  // --- ИЗБРАННОЕ ---

  Stream<QuerySnapshot> get favoritesStream {
    final currentUid = uid;
    if (currentUid == null) return const Stream.empty();
    return _db
        .collection('users')
        .doc(currentUid)
        .collection('favorites')
        .snapshots();
  }

  Future<void> toggleFavorite(Map<String, dynamic> product) async {
    final currentUid = uid;

    if (currentUid == null) {
      developer.log('Попытка лайка без авторизации',
          name: 'DatabaseService.auth');
      return;
    }

    final docId = product['id'].toString();
    final ref = _db
        .collection('users')
        .doc(currentUid)
        .collection('favorites')
        .doc(docId);

    try {
      final doc = await ref.get();
      if (doc.exists) {
        await ref.delete();
        developer.log('Товар ${product['name']} удален из избранного',
            name: 'DatabaseService.fav');
      } else {
        await ref.set({
          'id': product['id'],
          'name': product['name'],
          'price': product['price'],
          'image': product['image'],
          'brand': product['brand'],
          'addedAt': FieldValue.serverTimestamp(),
        });
        developer.log('Товар ${product['name']} добавлен в избранное',
            name: 'DatabaseService.fav');
      }
    } catch (e, stackTrace) {
      developer.log(
        'Ошибка в toggleFavorite',
        error: e,
        stackTrace: stackTrace,
        name: 'DatabaseService.error',
      );
    }
  }

  Future<bool> isFavorite(String productId) async {
    final currentUid = uid;
    if (currentUid == null) return false;
    try {
      final doc = await _db
          .collection('users')
          .doc(currentUid)
          .collection('favorites')
          .doc(productId)
          .get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }

  // --- ИСТОРИЯ ПРИМЕРОК ---

  Stream<QuerySnapshot> get historyStream {
    final currentUid = uid;
    if (currentUid == null) return const Stream.empty();
    return _db
        .collection('users')
        .doc(currentUid)
        .collection('history')
        .snapshots();
  }

  // Внутри класса DatabaseService
  Future<void> addToHistory(Map<String, dynamic> product) async {
    final currentUid = uid;
    if (currentUid == null) return;
    try {
      await _db.collection('users').doc(currentUid).collection('history').add({
        'id': product['id'],
        'name': product['name'],
        'price': product['price'],
        'image': product['image'],
        'brand': product['brand'],
        'viewedAt': FieldValue.serverTimestamp(),
      });
      developer.log('Добавлено в историю', name: 'DatabaseService');
    } catch (e) {
      developer.log('Ошибка истории', error: e, name: 'DatabaseService');
    }
  }
}
