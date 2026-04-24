import 'package:flutter/material.dart';
import '../helpers/firebase_helper.dart';
import '../helpers/history_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isFavorite = false;
  bool isLoading = false;

  String currentModelImage = 'assets/images/model.png';
  String currentOutfitName = 'Casual Classic';

  final List<Map<String, String>> trendingLooks = [
    {'name': 'Cyber Punk', 'image': 'assets/images/hudi.png', 'tag': 'HOT'},
    {'name': 'Street Wear', 'image': 'assets/images/fut.png', 'tag': 'NEW'},
    {
      'name': 'Minimalist',
      'image': 'assets/images/jeans.png',
      'tag': 'POPULAR'
    },
    {'name': 'Old Money', 'image': 'assets/images/kurtka.png', 'tag': 'TREND'},
  ];

  Future<void> _toggleFavorite() async {
    const String productId = 'classic_white_tshirt';
    final productData = {
      'name': currentOutfitName,
      'price': 1500,
      'image': currentModelImage,
      'category': 'Casual Look',
    };

    try {
      if (!FirebaseHelper.isUserAuthenticated()) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Нужна авторизация для избранного')),
        );
        return;
      }
      setState(() => isLoading = true);
      if (isFavorite) {
        await FirebaseHelper.removeFromFavorites(productId);
      } else {
        await FirebaseHelper.addToFavorites(productId,
            productData: productData);
      }
      if (!mounted) return;
      setState(() {
        isFavorite = !isFavorite;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Ошибка: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 25),
              _buildMainCard(),
              const SizedBox(height: 35),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Тренды недели 🔥',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5),
                ),
              ),
              const SizedBox(height: 16),
              _buildTrendingList(),
              const SizedBox(height: 35),
              ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable: HistoryManager.notifier,
                builder: (context, historyItems, _) {
                  return _buildRecentTryOns(historyItems);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingList() {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        padding: const EdgeInsets.only(left: 24, right: 8),
        scrollDirection: Axis.horizontal,
        itemCount: trendingLooks.length,
        itemBuilder: (context, index) {
          final look = trendingLooks[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                currentModelImage = look['image']!;
                currentOutfitName = look['name']!;
              });
            },
            child: Container(
              width: 160,
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.asset(look['image']!,
                        width: 160, height: 220, fit: BoxFit.cover),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7)
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xff8B5CF6).withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(look['tag']!,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                  Positioned(
                    bottom: 15,
                    left: 15,
                    child: Text(look['name']!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Row(
        // Убрал GestureDetector с иконкой
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Мой аватар',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
              Text('Персональный стайлинг',
                  style: TextStyle(fontSize: 13, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMainCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 420,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [Color(0xfff3e8ff), Color(0xfffff1f2)]),
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: Image.asset(
                    currentModelImage,
                    key: ValueKey<String>(currentModelImage),
                    height: 420,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 15,
                right: 15,
                child: _circleIcon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  isFavorite ? Colors.red : Colors.grey.shade700,
                  onTap: isLoading ? null : _toggleFavorite,
                  showLoader: isLoading,
                ),
              ),
            ],
          ),
          _buildCardDetails(),
        ],
      ),
    );
  }

  Widget _buildCardDetails() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        // Заменил Row на Column, чтобы убрать сайз справа
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Текущий образ',
              style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 4),
          Text(currentOutfitName,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _circleIcon(IconData icon, Color color,
      {VoidCallback? onTap, bool showLoader = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 45,
        width: 45,
        decoration:
            const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Center(
          child: showLoader
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2))
              : Icon(icon, size: 22, color: color),
        ),
      ),
    );
  }

  Widget _buildRecentTryOns(List<Map<String, dynamic>> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('История примерок',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          items.isEmpty
              ? const Text('Тут появятся вещи после примерки',
                  style: TextStyle(color: Colors.grey))
              : SizedBox(
                  height: 160,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _recentItem(item['image'], item['name']);
                    },
                  ),
                ),
        ],
      ),
    );
  }

  Widget _recentItem(String path, String title) {
    return GestureDetector(
      onTap: () => setState(() {
        currentModelImage = path;
        currentOutfitName = title;
      }),
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 15),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child:
                  Image.asset(path, height: 130, width: 110, fit: BoxFit.cover),
            ),
            const SizedBox(height: 5),
            Text(title,
                style:
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}
