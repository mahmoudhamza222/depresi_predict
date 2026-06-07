import 'package:flutter/material.dart';

import 'splash_screen.dart'; // ✅ إضافة
import 'ui.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Depressi Predict',
      theme: AppTheme.light(),
      home: const SplashScreen(), // ✅ التعديل هنا
    );
  }
}