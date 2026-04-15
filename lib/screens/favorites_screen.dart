import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Scaffold(body: Center(child: Text("Войдите в аккаунт")));
    }

    final favRef = FirebaseDatabase.instance.ref(
      "users/${user!.uid}/favorites",
    );

    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xfff3e8ff),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                Expanded(
                  child: StreamBuilder(
                    stream: favRef.onValue,
                    builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
                      if (snapshot.hasError) {
                        return const Center(child: Text("Ошибка"));
                      }

                      if (!snapshot.hasData ||
                          snapshot.data!.snapshot.value == null) {
                        return const Center(
                          child: Text(
                            "В избранном пока пусто",
                            style: TextStyle(color: Colors.grey),
                          ),
                        );
                      }

                      final rawData = snapshot.data!.snapshot.value;
                      List<Map<dynamic, dynamic>> items = [];

                      // Исправлено: блоки if всегда со скобками {}
                      if (rawData is Map) {
                        rawData.forEach((key, value) {
                          if (value != null) {
                            items.add(Map<dynamic, dynamic>.from(value as Map));
                          }
                        });
                      } else if (rawData is List) {
                        for (var value in rawData) {
                          if (value != null) {
                            items.add(Map<dynamic, dynamic>.from(value as Map));
                          }
                        }
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          return _itemCard(items[index], favRef);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios, color: Color(0xff8B5CF6)),
          ),
          const Text(
            'Избранное',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(Map<dynamic, dynamic> item, DatabaseReference ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            "${item['image']}",
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.shopping_bag_outlined);
            },
          ),
        ),
        title: Text(
          "${item['name']}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "${item['price']}",
          style: const TextStyle(
            color: Color(0xff8B5CF6),
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.favorite, color: Colors.redAccent),
          onPressed: () {
            // Удаляем товар из базы по его ID
            ref.child("${item['id']}").remove();
          },
        ),
      ),
    );
  }
}
