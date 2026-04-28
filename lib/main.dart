import 'package:flutter/material.dart';
//import 'package:flutter_application_1/features/home/home.dart';
import 'package:flutter_application_1/features/Notas_Page/notas.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NotasPage(),
    );
  }
}
