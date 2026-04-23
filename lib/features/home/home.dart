import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/domain/subject_item.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
       
       final subjects = <SubjectItem>[
      SubjectItem(
        title: 'PLATAFORMAS\nMÓVILES',
        score: 87,
        iconPath: 'assets/icons/mobile.png',
      ),
      SubjectItem(
        title: 'INTELIGENCIA\nARTIFICIAL',
        score: 85,
        iconPath: 'assets/icons/ai.png',
      ),
      SubjectItem(
        title: 'INGENIERÍA DE\nSOFTWARE',
        score: 89,
        iconPath: 'assets/icons/software.png',
      ),
      SubjectItem(
        title: 'REDES DE\nCOMPUTADORAS',
        score: 84,
        iconPath: 'assets/icons/networks.png',
      ),
      SubjectItem(
        title: 'TESIS DE GRADO I',
        score: 75,
        iconPath: 'assets/icons/thesis.png',
      ),
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Home Page')),
      body: Center(child: Text('Welcome to the Home Page!')),
    );
  }
}
