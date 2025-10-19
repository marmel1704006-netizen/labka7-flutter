import 'package:flutter/material.dart';
import 'corner_configurator_screen.dart'; // Імпортуємо новий екран

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Лабораторна 7 (Варіант 2)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Встановлюємо наш конфігуратор як головний екран
      home: const CornerConfiguratorScreen(),
    );
  }
}