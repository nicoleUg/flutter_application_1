import 'package:flutter/material.dart';
//import 'features/home/home.dart';
import 'features/Notas_Page/notas.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotasPage(),
      //home: Homepage()
    );
  }
}
