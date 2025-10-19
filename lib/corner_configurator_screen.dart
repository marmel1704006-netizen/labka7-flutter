import 'package:flutter/material.dart';

// Головний віджет має бути Stateful, оскільки його стан (значення повзунків) змінюється
class CornerConfiguratorScreen extends StatefulWidget {
  const CornerConfiguratorScreen({super.key});

  @override
  State<CornerConfiguratorScreen> createState() => _CornerConfiguratorScreenState();
}

class _CornerConfiguratorScreenState extends State<CornerConfiguratorScreen> {
  // Змінні стану для 4-х кутів. Початкове значення 20.0
  double _topLeftRadius = 20.0;
  double _topRightRadius = 20.0;
  double _bottomLeftRadius = 20.0;
  double _bottomRightRadius = 20.0;

  // Допоміжна функція для створення повзунка та підпису
  Widget _buildRadiusSlider(String label, double currentValue, Function(double) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Відображення поточного значення
          Text('$label: ${currentValue.toStringAsFixed(1)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),

          Slider(
            value: currentValue,
            min: 0.0,
            max: 75.0, // Макс. радіус, оскільки контейнер 150x150 (75 - половина)
            onChanged: onChanged, // Функція, яка викликає setState
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Mary (Варіант 2.17)'),
        backgroundColor: Colors.blue, // Колір відповідно до контейнера
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // ГОЛОВНИЙ КОНТЕЙНЕР 150x150 СИНЬОГО КОЛЬОРУ
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue, // Синій колір
                borderRadius: BorderRadius.only(
                  // Динамічне застосування радіусів
                  topLeft: Radius.circular(_topLeftRadius),
                  topRight: Radius.circular(_topRightRadius),
                  bottomLeft: Radius.circular(_bottomLeftRadius),
                  bottomRight: Radius.circular(_bottomRightRadius),
                ),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, offset: Offset(2, 2), blurRadius: 6),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // СЕКЦІЯ ПОВЗУНКІВ
            SizedBox(
              width: 350, // Обмежуємо ширину для кращого вигляду на великих екранах
              child: Column(
                children: [
                  // 1. Верхній Лівий
                  _buildRadiusSlider(
                    'Верхній Лівий', _topLeftRadius,
                        (newValue) => setState(() => _topLeftRadius = newValue),
                  ),

                  // 2. Верхній Правий
                  _buildRadiusSlider(
                    'Верхній Правий', _topRightRadius,
                        (newValue) => setState(() => _topRightRadius = newValue),
                  ),

                  // 3. Нижній Лівий
                  _buildRadiusSlider(
                    'Нижній Лівий', _bottomLeftRadius,
                        (newValue) => setState(() => _bottomLeftRadius = newValue),
                  ),

                  // 4. Нижній Правий
                  _buildRadiusSlider(
                    'Нижній Правий', _bottomRightRadius,
                        (newValue) => setState(() => _bottomRightRadius = newValue),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}