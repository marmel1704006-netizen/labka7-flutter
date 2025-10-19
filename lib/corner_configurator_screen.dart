import 'package:flutter/material.dart';

class CornerConfiguratorScreen extends StatefulWidget {
  const CornerConfiguratorScreen({super.key});

  @override
  State<CornerConfiguratorScreen> createState() => _CornerConfiguratorScreenState();
}

class _CornerConfiguratorScreenState extends State<CornerConfiguratorScreen> {
  double _topLeftRadius = 20.0;
  double _topRightRadius = 20.0;
  double _bottomLeftRadius = 20.0;
  double _bottomRightRadius = 20.0;

  Widget _buildRadiusSlider(String label, double currentValue, Function(double) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text('$label: ${currentValue.toStringAsFixed(1)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),

          Slider(
            value: currentValue,
            min: 0.0,
            max: 75.0,
            onChanged: onChanged,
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
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),


            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(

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


            SizedBox(
              width: 350,
              child: Column(
                children: [
                  // верхній лівий
                  _buildRadiusSlider(
                    'Верхній Лівий', _topLeftRadius,
                        (newValue) => setState(() => _topLeftRadius = newValue),
                  ),

                  // верхній правий
                  _buildRadiusSlider(
                    'Верхній Правий', _topRightRadius,
                        (newValue) => setState(() => _topRightRadius = newValue),
                  ),

                  // нижній лівий
                  _buildRadiusSlider(
                    'Нижній Лівий', _bottomLeftRadius,
                        (newValue) => setState(() => _bottomLeftRadius = newValue),
                  ),

                  // нижній правий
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