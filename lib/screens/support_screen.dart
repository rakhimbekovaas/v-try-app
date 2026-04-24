import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      appBar: AppBar(
        title: const Text(
          'Поддержка',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContactSection(),
            const SizedBox(height: 32),
            const Text(
              'Частые вопросы',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildFAQItem(
              'Как работает виртуальная примерка?',
              'Наша нейросеть анализирует ваши параметры тела и накладывает одежду на вашу модель в реальном времени.',
            ),
            _buildFAQItem(
              'Сколько стоит доставка?',
              'Доставка бесплатная при заказе от 15 000 ₸. В остальных случаях — 1 500 ₸.',
            ),
            _buildFAQItem(
              'Как изменить параметры тела?',
              'Перейдите в Профиль -> Мои параметры тела. Там вы сможете обновить рост, вес и объемы.',
            ),
            _buildFAQItem(
              'Как вернуть товар?',
              'Вы можете вернуть товар в течение 14 дней через любой пункт выдачи, если сохранены бирки.',
            ),
          ],
        ),
      ),
    );
  }

  // Блок с кнопками связи
  Widget _buildContactSection() {
    return Column(
      children: [
        _contactCard(
          Icons.chat_bubble_outline_rounded,
          'Написать в Telegram',
          'Самый быстрый способ получить ответ',
          () {
            /* Ссылка на ТГ */
          },
        ),
        const SizedBox(height: 12),
        _contactCard(
          Icons.email_outlined,
          'Написать на почту',
          'support@virtualstyle.kz',
          () {
            /* Открыть почту */
          },
        ),
      ],
    );
  }

  Widget _contactCard(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xfff5f3ff),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: const Color(0xff8B5CF6)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Colors.black26,
            ),
          ],
        ),
      ),
    );
  }

  // Раскрывающиеся списки FAQ
  Widget _buildFAQItem(String question, String answer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ExpansionTile(
        shape: const RoundedRectangleBorder(side: BorderSide.none),
        title: Text(
          question,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: TextStyle(color: Colors.grey[700], height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
