import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:my_app/helpers/error_handler.dart';
import 'dart:developer' as dev;
import 'dart:async';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  bool showPassword = false;
  bool isLoading = false;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> _signUp() async {
    // Убираем фокус с клавиатуры
    FocusScope.of(context).unfocus();

    // 1. Простая проверка полей
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      _showNotification("Заполните все поля", isError: true);
      return;
    }

    if (passwordController.text.length < 6) {
      _showNotification("Пароль должен быть от 6 символов", isError: true);
      return;
    }

    setState(() => isLoading = true);

    try {
      dev.log('Начало регистрации для: ${emailController.text.trim()}',
          name: 'registration');

      // 2. Регистрация в Firebase Auth
      dev.log('Создаю пользователя в Firebase Auth', name: 'registration');
      final userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      dev.log('Пользователь создан: ${userCredential.user?.uid}',
          name: 'registration');

      // 3. Сохранение в Firestore (если Auth прошел успешно)
      if (userCredential.user != null) {
        dev.log('Сохраняю данные в Firestore', name: 'registration');

        try {
          // Добавляем таймаут 5 секунд для Firestore операции
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userCredential.user!.uid)
              .set({
            'uid': userCredential.user!.uid,
            'name': nameController.text.trim(),
            'email': emailController.text.trim(),
            'createdAt': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true)).timeout(
            const Duration(seconds: 5),
            onTimeout: () {
              dev.log('Таймаут при сохранении в Firestore',
                  name: 'registration');
              throw TimeoutException('Firestore timeout');
            },
          );

          dev.log('Данные успешно сохранены в Firestore', name: 'registration');
        } catch (firestoreError) {
          dev.log('Ошибка при сохранении в Firestore: $firestoreError',
              name: 'registration');
          // Продолжаем даже если Firestore ошибся - пользователь уже в Auth
        }
      }

      // Переход на главную
      if (mounted) {
        dev.log('Переход на /home', name: 'registration');
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      dev.log('Ошибка при регистрации: $e', name: 'registration');

      // Используем универсальный обработчик ошибок для всех платформ
      String humanMessage = ErrorHandler.getErrorMessage(e);

      if (mounted) {
        _showNotification(humanMessage, isError: true);
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showNotification(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.redAccent : Colors.green,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      body: Stack(
        children: [
          // Декор
          _circle(
              top: -100, right: -50, size: 250, color: const Color(0xfff3e8ff)),
          _circle(
              bottom: -80,
              left: -60,
              size: 200,
              color: const Color(0xfffdf4ff)),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios,
                        color: Color(0xff8B5CF6)),
                  ),
                  const SizedBox(height: 20),
                  const Text('Создать аккаунт',
                      style:
                          TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const Text('Присоединяйтесь к V-Try прямо сейчас',
                      style: TextStyle(color: Colors.grey, fontSize: 16)),
                  const SizedBox(height: 40),
                  _inputField(
                      controller: nameController,
                      label: 'Ваше имя',
                      icon: Icons.person_outline),
                  const SizedBox(height: 20),
                  _inputField(
                      controller: emailController,
                      label: 'Email',
                      icon: Icons.email_outlined),
                  const SizedBox(height: 20),
                  _inputField(
                      controller: passwordController,
                      label: 'Пароль',
                      icon: Icons.lock_outline,
                      isPassword: true),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _signUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff8B5CF6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18)),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2))
                          : const Text('Зарегистрироваться',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(
      {double? top,
      double? right,
      double? bottom,
      double? left,
      required double size,
      required Color color}) {
    return Positioned(
      top: top,
      right: right,
      bottom: bottom,
      left: left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }

  Widget _inputField(
      {required TextEditingController controller,
      required String label,
      required IconData icon,
      bool isPassword = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? !showPassword : false,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xff8B5CF6)),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                      showPassword ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => showPassword = !showPassword),
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        ),
      ),
    );
  }
}
