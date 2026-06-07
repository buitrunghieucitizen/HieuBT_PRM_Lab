import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AppBook());
}

class AppBook extends StatelessWidget {
  const AppBook({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng Đọc Sách',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
