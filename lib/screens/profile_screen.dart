import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../helpers/favorites_manager.dart';
import '../helpers/history_manager.dart';
import 'favorites_screen.dart';
import 'body_parameters_screen.dart';
import 'history_screen.dart';
import 'support_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String userName = "Пользователь";

  String get _userEmail {
    final email = FirebaseAuth.instance.currentUser?.email;
    return (email == null || email.trim().isEmpty) ? '—' : email;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 24),
            _buildStatsSection(),
            const SizedBox(height: 24),
            _buildMenu(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffC084FC), Color(0xff8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 50, 24, 40),
      child: Column(
        children: [
          const Text(
            'Мой Профиль',
            style: TextStyle(
                color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          _buildAvatar(),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
              color: Colors.white24, shape: BoxShape.circle),
          child: CircleAvatar(
            radius: 55,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person_rounded,
              size: 60,
              color: const Color(0xff8B5CF6).withValues(alpha: 0.8),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          userName,
          style: const TextStyle(
              color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        Text(
          _userEmail,
          style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return AnimatedBuilder(
      animation: Listenable.merge(
          [FavoritesManager.notifier, HistoryManager.notifier]),
      builder: (context, _) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            _statCard(HistoryManager.items.length.toString(), "Примерок"),
            const SizedBox(width: 12),
            _statCard(FavoritesManager.items.length.toString(), "Избранное"),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 10),
          ],
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff8B5CF6)),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 20, offset: Offset(0, 10)),
          ],
        ),
        child: Column(
          children: [
            _menuItem(Icons.favorite_rounded, "Избранные товары", () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const FavoritesScreen()));
            }),
            _divider(),
            _menuItem(Icons.accessibility_new_rounded, "Мои параметры тела",
                () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const BodyParametersScreen()));
            }),
            _divider(),
            _menuItem(Icons.history_rounded, "История примерок", () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const HistoryScreen()));
            }),
            _divider(),
            _menuItem(Icons.help_outline_rounded, "Поддержка", () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SupportScreen()));
            }),
            _divider(),
            _menuItem(Icons.logout_rounded, "Выйти из аккаунта", () {
              // Просто возвращаемся на экран входа без Firebase signOut
              Navigator.pushReplacementNamed(context, '/login');
            }, isDestructive: true),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap,
      {bool isDestructive = false}) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDestructive ? Colors.red[50] : const Color(0xfff5f3ff),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.redAccent : const Color(0xff8B5CF6),
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: isDestructive ? Colors.redAccent : Colors.black87,
        ),
      ),
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.black26),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
    );
  }

  Widget _divider() => const Divider(
      height: 1, indent: 70, endIndent: 20, color: Color(0xfff5f5f5));
}
