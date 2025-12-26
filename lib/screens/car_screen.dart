import 'package:flutter/material.dart';

class CarScreen extends StatefulWidget {
  const CarScreen({super.key});

  @override
  State<CarScreen> createState() => _CarScreenState();
}

class _CarScreenState extends State<CarScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Image.network('https://picsum.photos/200/300?random=1'),
        Text('Car Page', style: TextStyle(color: Colors.pink, fontSize: 40),)
      ],
    );
  }
}
