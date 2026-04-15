import 'package:flutter/material.dart';

class BodySetupScreen extends StatefulWidget {
  const BodySetupScreen({super.key});

  @override
  State<BodySetupScreen> createState() => _BodySetupScreenState();
}

class _BodySetupScreenState extends State<BodySetupScreen> {
  double _height = 170;
  double _weight = 70;
  String _gender = "male"; // male или female
  String _bodyType = "regular"; // slim, regular, athletic

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xfff3e8ff), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      _buildTopTitle(),
                      _buildGenderSelection(),
                      _buildParamsSelection(),
                      _buildBodyTypeSelection(),
                      _buildPreview(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  // Шапка с прогрессом
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.black54),
              ),
              Expanded(
                child: Row(
                  children: [
                    _progressSegment(active: true),
                    const SizedBox(width: 8),
                    _progressSegment(active: true),
                    const SizedBox(width: 8),
                    _progressSegment(active: false),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Шаг 2 из 3",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _progressSegment({required bool active}) {
    return Expanded(
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: active
              ? const LinearGradient(
                  colors: [Color(0xffC084FC), Color(0xffA78BFA)],
                )
              : null,
          color: active ? null : Colors.grey[200],
        ),
      ),
    );
  }

  Widget _buildTopTitle() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.purple[50],
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Icon(
            Icons.straighten,
            color: Color(0xff8B5CF6),
            size: 32,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Параметры тела",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          "Укажите ваши параметры для точной примерки",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  // Выбор пола
  Widget _buildGenderSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Пол",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _genderBtn("Мужской", "male"),
            const SizedBox(width: 12),
            _genderBtn("Женский", "female"),
          ],
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _genderBtn(String label, String value) {
    bool isSel = _gender == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _gender = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            gradient: isSel
                ? const LinearGradient(
                    colors: [Color(0xffC084FC), Color(0xffA78BFA)],
                  )
                : null,
            color: isSel ? null : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: isSel ? null : Border.all(color: Colors.grey[200]!),
            boxShadow: isSel
                ? [
                    BoxShadow(
                      color: Colors.purple.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSel ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Рост и Вес (Слайдеры)
  Widget _buildParamsSelection() {
    return Row(
      children: [
        _paramSlider(
          "Рост (см)",
          _height,
          140,
          210,
          (v) => setState(() => _height = v),
        ),
        const SizedBox(width: 16),
        _paramSlider(
          "Вес (кг)",
          _weight,
          40,
          150,
          (v) => setState(() => _weight = v),
        ),
      ],
    );
  }

  Widget _paramSlider(
    String title,
    double val,
    double min,
    double max,
    Function(double) onChanged,
  ) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              children: [
                Slider(
                  value: val,
                  min: min,
                  max: max,
                  activeColor: const Color(0xff8B5CF6),
                  onChanged: onChanged,
                ),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text: "${val.toInt()}",
                        style: const TextStyle(color: Color(0xff8B5CF6)),
                      ),
                      TextSpan(
                        text: title.contains("см") ? " см" : " кг",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // Тип телосложения
  Widget _buildBodyTypeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Тип телосложения",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _bodyTypeBtn("Худое", "▮", "slim"),
            const SizedBox(width: 8),
            _bodyTypeBtn("Обычное", "▮▮", "regular"),
            const SizedBox(width: 8),
            _bodyTypeBtn("Спорт", "▮▮▮", "athletic"),
          ],
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _bodyTypeBtn(String label, String icon, String value) {
    bool isSel = _bodyType == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _bodyType = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            gradient: isSel
                ? const LinearGradient(
                    colors: [Color(0xffC084FC), Color(0xffA78BFA)],
                  )
                : null,
            color: isSel ? null : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: isSel ? null : Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            children: [
              Text(
                icon,
                style: TextStyle(
                  fontSize: 20,
                  color: isSel ? Colors.white : Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: isSel ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Предпросмотр
  Widget _buildPreview() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.purple[50]!.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          const Icon(Icons.person, size: 80, color: Color(0xffC084FC)),
          const SizedBox(height: 12),
          Text(
            "${_gender == "male" ? "Мужчина" : "Женщина"}, ${_height.toInt()} см, ${_weight.toInt()} кг",
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Кнопка внизу
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xffC084FC), Color(0xffA78BFA)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.purple.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Создать аватара",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
