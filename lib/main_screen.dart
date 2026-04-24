import 'package:flutter/material.dart';
import 'package:my_app/screens/catalog_screen.dart';
import 'package:my_app/screens/favorites_screen.dart';
import 'package:my_app/screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Список экранов, между которыми переключаются кнопки
  final List<Widget> _screens = [
    const CatalogScreen(), // Индекс 0
    const FavoritesScreen(), // Индекс 1
    const ProfileScreen(), // Индекс 2
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Текущий экран выбирается из списка по индексу
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        // Настройки стиля
        selectedItemColor: const Color(0xff8B5CF6), // Твой фиолетовый
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed, // Чтобы кнопки не прыгали
        backgroundColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Каталог',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_rounded),
            label: 'Избранное',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}
