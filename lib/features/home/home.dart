import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/component/header_card.dart';
import 'package:flutter_application_1/features/home/component/subject_card.dart';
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
        color: const Color.fromARGB(255, 204, 187, 58),
      ),
      SubjectItem(
        title: 'INTELIGENCIA\nARTIFICIAL',
        score: 85,
        iconPath: 'assets/icons/ai.png',
        color: const Color(0xFF0E5A96),
      ),
      SubjectItem(
        title: 'INGENIERÍA DE\nSOFTWARE',
        score: 89,
        iconPath: 'assets/icons/software.png',
        color: const Color(0xFF0E5A96),
      ),
      SubjectItem(
        title: 'REDES DE\nCOMPUTADORAS',
        score: 84,
        iconPath: 'assets/icons/networks.png',
        color: const Color(0xFF0E5A96),
      ),
      SubjectItem(
        title: 'TESIS DE GRADO I',
        score: 75,
        iconPath: 'assets/icons/thesis.png',
        color: const Color(0xFF0E5A96),
      ),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFEFF2F3),
      // appBar: AppBar(title: Text('Home Page')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              
              children: [
                const HeaderCard(),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    itemCount: subjects.length,
                    itemBuilder: (context, index) {
                      final subject = subjects[index];
                      return Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: SubjectCard(item: subject),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        )
      )
    );
  }
}
