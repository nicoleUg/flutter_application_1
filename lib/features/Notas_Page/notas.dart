import 'package:flutter/material.dart';
import 'component/header_card.dart';
import 'component/semester_banner.dart';
import 'component/subject_card.dart';
import 'domain/subject_item.dart';
import 'domain/scrore_row.dart';

class NotasPage extends StatefulWidget {
  const NotasPage({super.key});

  @override
  State<NotasPage> createState() => _NotasPageState();
}

class _NotasPageState extends State<NotasPage> {
  int? expandedIndex;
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
        code: 'SIS-410',
        score: 80,
        iconPath: 'assets/icons/database.png',
        color: const Color(0xFF0E5A96),
        expanded: true,
        teacher: 'Ing. Quezada',
        credits: 4,
        finalScore: 75,
        approved: true,
        partials: const [
          ScoreRow(label: 'Parcial 1:', value: '60'),
          ScoreRow(label: 'Parcial 2:', value: '90'),
          ScoreRow(label: 'Trabajos Prácticos:', value: '91'),
          ScoreRow(label: 'Examen Final:', value: '70'),
          ScoreRow(label: 'Asistencia:', value: '80%'),
        ],
      ),
      SubjectItem(
        title: 'INTELIGENCIA ARTIFICIAL',
        code: 'SIS-400',
        score: 100,
        iconPath: 'assets/icons/ai.png',
        color: const Color(0xFF0E5A96),
        expanded: true,
        teacher: 'Ing. Pepe',
        credits: 4,
        finalScore: 100,
        approved: true,
        partials: const [
          ScoreRow(label: 'Parcial 1:', value: '100'),
          ScoreRow(label: 'Parcial 2:', value: '100'),
          ScoreRow(label: 'Trabajos Prácticos:', value: '100'),
          ScoreRow(label: 'Examen Final:', value: '100'),
          ScoreRow(label: 'Asistencia:', value: '100%'),
        ],
      ),
      SubjectItem(
        title: 'INGENIERÍA DE SOFTWARE',
        code: 'SIS-430',
        score: 89,
        iconPath: 'assets/icons/software.png',
        color: const Color(0xFF0E5A96),
        expanded: true,
        teacher: 'Ing. Pedrito',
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
        title: 'REDES DE COMPUTADORAS',
        code: 'SIS-440',
        score: 84,
        iconPath: 'assets/icons/networks.png',
        color: const Color(0xFF0E5A96),
        expanded: true,
        teacher: 'Ing. Pepito',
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
        title: 'TESIS DE GRADO I',
        code: 'SIS-450',
        score: 75,
        iconPath: 'assets/icons/thesis.png',
        color: const Color(0xFF0E5A96),
        expanded: true,
        teacher: 'Ing. Peposo',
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
                        for (int index = 0; index < subjects.length; index++) ...[
                          SubjectCard(
                            item: subjects[index],
                            expanded: expandedIndex == index,
                            onTap: () {
                              setState(() {
                                expandedIndex =
                                    expandedIndex == index ? null : index;
                              });
                            },
                          ),  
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
