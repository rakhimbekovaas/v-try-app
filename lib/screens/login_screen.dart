import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:developer' as dev;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool showPassword = false;
  bool isLoading = false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Основная функция входа
  Future<void> _signIn() async {
    FocusScope.of(context).unfocus(); // Прячем клавиатуру
    
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      _showError("Заполните все поля");
      return;
    }

    setState(() => isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (mounted) {
        dev.log('Успешный вход!', name: 'auth');
        // Переходим на /home, где нас ждут 4 стабильные кнопки
        Navigator.pushReplacementNamed(context, '/home');
      }
    } on FirebaseAuthException catch (e) {
      String message = "Ошибка входа";
      // Обработка разных кодов ошибок Firebase
      if (e.code == 'user-not-found' || e.code == 'invalid-email' || e.code == 'invalid-credential') {
        message = "Неверный email или пароль";
      } else if (e.code == 'wrong-password') {
        message = "Неверный пароль";
      }
      _showError(message);
    } catch (e) {
      _showError("Что-то пошло не так: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg), 
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating, // Красивое всплывающее уведомление
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      body: Stack(
        children: [
          // Декоративные круги (твой дизайн)
          _circle(top: -100, right: -50, size: 250, color: const Color(0xfff3e8ff)),
          _circle(bottom: -80, left: -60, size: 200, color: const Color(0xfffdf4ff)),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  // Иконка в коробке
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.auto_awesome, color: Color(0xff8B5CF6), size: 32),
                  ),
                  const SizedBox(height: 32),
                  const Text('С возвращением!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  const Text('Войдите, чтобы продолжить', style: TextStyle(color: Colors.grey, fontSize: 16)),
                  const SizedBox(height: 48),

                  // Поле Email
                  _inputField(
                    controller: emailController, 
                    label: 'Email', 
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 20),
                  
                  // Поле Пароль
                  _inputField(
                    controller: passwordController, 
                    label: 'Пароль', 
                    icon: Icons.lock_outline, 
                    isPassword: true
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // Здесь можно добавить логику сброса пароля
                      },
                      child: const Text('Забыли пароль?', style: TextStyle(color: Color(0xff8B5CF6))),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Кнопка входа
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _signIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff8B5CF6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        elevation: 0,
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 24, 
                              height: 24, 
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                            )
                          : const Text('Войти', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),

                  const SizedBox(height: 24),
                  Center(
                    child: TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: const Text(
                        'Нет аккаунта? Зарегистрируйтесь',
                        style: TextStyle(color: Color(0xff8B5CF6), fontWeight: FontWeight.bold),
                      ),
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

  // Виджет для кругов
  Widget _circle({double? top, double? right, double? bottom, double? left, required double size, required Color color}) {
    return Positioned(
      top: top, right: right, bottom: bottom, left: left,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
    );
  }

  // Виджет для полей ввода
  Widget _inputField({
    required TextEditingController controller, 
    required String label, 
    required IconData icon, 
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? !showPassword : false,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xff8B5CF6)),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(showPassword ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => showPassword = !showPassword),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        ),
      ),
    );
  }
}
