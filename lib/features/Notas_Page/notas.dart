import 'package:flutter/material.dart';
import 'component/header_card.dart';
import 'component/semester_banner.dart';
import 'component/subject_card.dart';
import 'domain/subject_item.dart';
import 'domain/scrore_row.dart';

class NotasPage extends StatelessWidget {
  const NotasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = <SubjectItem>[
      SubjectItem(
        title: 'PLATAFORMAS MÓVILES',
        code: 'SIS-420',
        score: 87,
        iconPath: 'assets/icons/mobile.png',
        color: const Color(0xFFD5AF32),
        expanded: true,
        teacher: 'Ing. Percy Tomicha',
        credits: 4,
        finalScore: 92,
        approved: true,
        partials: const [
          ScoreRow(label: 'Parcial 1:', value: '90'),
          ScoreRow(label: 'Parcial 2:', value: '94'),
          ScoreRow(label: 'Trabajos Prácticos:', value: '91'),
          ScoreRow(label: 'Examen Final:', value: '93'),
          ScoreRow(label: 'Asistencia:', value: '95%'),
        ],
      ),
      SubjectItem(
        title: 'BASE DE DATOS II',
        score: 87,
        iconPath: 'assets/icons/database.png',
        color: const Color(0xFF0E5A96),
      ),
      SubjectItem(
        title: 'INTELIGENCIA ARTIFICIAL',
        score: 85,
        iconPath: 'assets/icons/ai.png',
        color: const Color(0xFF0E5A96),
      ),
      SubjectItem(
        title: 'INGENIERÍA DE SOFTWARE',
        score: 89,
        iconPath: 'assets/icons/software.png',
        color: const Color(0xFF0E5A96),
      ),
      SubjectItem(
        title: 'REDES DE COMPUTADORAS',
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
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                const HeaderCard(),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF2F4F5),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                      children: [
                        const SemesterBanner(),
                        const SizedBox(height: 12),
                        for (final subject in subjects) ...[
                          SubjectCard(item: subject),
                          const SizedBox(height: 12),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
