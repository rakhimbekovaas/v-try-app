import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BodyParametersScreen extends StatefulWidget {
  const BodyParametersScreen({super.key});

  @override
  State<BodyParametersScreen> createState() => _BodyParametersScreenState();
}

class _BodyParametersScreenState extends State<BodyParametersScreen> {
  // Текущие значения
  double _height = 170;
  double _weight = 60;
  double _chest = 90;
  double _waist = 65;

  // Состояние: true - крутим ползунки, false - смотрим текст
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  // Загружаем данные из памяти телефона
  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _height = prefs.getDouble('height') ?? 170;
      _weight = prefs.getDouble('weight') ?? 60;
      _chest = prefs.getDouble('chest') ?? 90;
      _waist = prefs.getDouble('waist') ?? 65;
    });
  }

  // Сохраняем и выходим из режима редактирования
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('height', _height);
    await prefs.setDouble('weight', _weight);
    await prefs.setDouble('chest', _chest);
    await prefs.setDouble('waist', _waist);

    setState(() {
      _isEditing = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Параметры успешно обновлены ✨"),
          backgroundColor: Color(0xff8B5CF6),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffaf5ff),
      appBar: AppBar(
        title: const Text('Мои параметры',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildAvatarSection(),
            const SizedBox(height: 32),

            // ПЕРЕКЛЮЧАТЕЛЬ КОНТЕНТА
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _isEditing ? _buildEditLayout() : _buildViewLayout(),
            ),

            const SizedBox(height: 40),
            _buildMainButton(),
          ],
        ),
      ),
    );
  }

  // --- ЭКРАН ПРОСМОТРА (Только текст) ---
  Widget _buildViewLayout() {
    return Container(
      key: const ValueKey(1),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)
        ],
      ),
      child: Column(
        children: [
          _parameterRow("Рост", "${_height.round()} см"),
          _divider(),
          _parameterRow("Вес", "${_weight.round()} кг"),
          _divider(),
          _parameterRow("Обхват груди", "${_chest.round()} см"),
          _divider(),
          _parameterRow("Обхват талии", "${_waist.round()} см"),
        ],
      ),
    );
  }

  Widget _parameterRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          Text(value,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // --- ЭКРАН РЕДАКТИРОВАНИЯ (Ползунки) ---
  Widget _buildEditLayout() {
    return Column(
      key: const ValueKey(2),
      children: [
        _sliderBlock("Рост", _height, 140, 210, "см",
            (v) => setState(() => _height = v)),
        _sliderBlock(
            "Вес", _weight, 40, 150, "кг", (v) => setState(() => _weight = v)),
        _sliderBlock("Обхват груди", _chest, 70, 130, "см",
            (v) => setState(() => _chest = v)),
        _sliderBlock("Обхват талии", _waist, 50, 110, "см",
            (v) => setState(() => _waist = v)),
      ],
    );
  }

  Widget _sliderBlock(String label, double val, double min, double max,
      String unit, Function(double) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text("${val.round()} $unit",
                  style: const TextStyle(
                      color: Color(0xff8B5CF6), fontWeight: FontWeight.bold)),
            ],
          ),
          Slider(
            value: val,
            min: min,
            max: max,
            activeColor: const Color(0xff8B5CF6),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // --- КНОПКА УПРАВЛЕНИЯ ---
  Widget _buildMainButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed:
            _isEditing ? _saveData : () => setState(() => _isEditing = true),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              _isEditing ? const Color(0xff22C55E) : const Color(0xff8B5CF6),
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: Text(
          _isEditing ? "СОХРАНИТЬ" : "ИЗМЕНИТЬ ПАРАМЕТРЫ",
          style: const TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Center(
      child: Container(
        height: 100,
        width: 100,
        decoration:
            const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: const Icon(Icons.accessibility_new_rounded,
            size: 50, color: Color(0xff8B5CF6)),
      ),
    );
  }

  Widget _divider() => Divider(height: 1, color: Colors.grey[100]);
}
