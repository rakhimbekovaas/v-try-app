import 'package:flutter/material.dart';
import 'dart:math' as math;

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 375),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Заголовок
                Padding(
                  padding: const EdgeInsets.only(top: 32),
                  child: Column(
                    children: const [
                      Text(
                        'VTry',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Примерь одежду до покупки',
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                    ],
                  ),
                ),

                // Центральная часть с моделью
                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Фиолетовая обводка
                        SizedBox(
                          width: 280,
                          height: 350,
                          child: CustomPaint(painter: _GradientBorderPainter()),
                        ),

                        // Изображение модели
                        // Изображение модели
                        Image.asset(
                          'assets/images/welcome.png',
                          height: 400,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),

                        // Декоративные элементы
                        Positioned(
                          top: 32,
                          left: 16,
                          child: Transform.rotate(
                            angle: -12 * math.pi / 180,
                            child: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 48,
                          right: 32,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: const BoxDecoration(
                              color: Color(0xffC084FC),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 64,
                          left: 48,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 48,
                          right: 16,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              color: Color(0xffFACC15),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Текст под изображением
                const Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Создай своего цифрового двойника и смотри\nкак вещи сидят на тебе',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ),

                // Кнопки
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xffC084FC), Color(0xffA78BFA)],
                            ),
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              'создать аватара',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        child: const Text(
                          'Уже есть акаунт',
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Фиолетовая градиентная рамка
class _GradientBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xffA78BFA), Color(0xffC084FC), Color(0xffA78BFA)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final path = Path()
      ..moveTo(size.width / 2, 20)
      ..cubicTo(
        size.width * 0.7,
        20,
        size.width * 0.9,
        60,
        size.width * 0.9,
        140,
      )
      ..cubicTo(size.width, 220, size.width * 0.8, 310, size.width / 2, 330)
      ..cubicTo(
        size.width * 0.2,
        310,
        size.width * 0.05,
        220,
        size.width * 0.1,
        140,
      )
      ..cubicTo(size.width * 0.15, 60, size.width * 0.3, 20, size.width / 2, 20)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
