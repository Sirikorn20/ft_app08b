import 'package:flutter/material.dart';
import 'package:ft_app08b/screens/home_screen.dart';

void main() {
  runApp(const CSApp());
}

class CSApp extends StatelessWidget {
  const CSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CSApp08b',
      theme: ThemeData(
        primaryColor: Colors.cyanAccent
      ),
      home: const CSHome(),
    );
  }
}



