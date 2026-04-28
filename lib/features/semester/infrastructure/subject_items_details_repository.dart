import 'dart:ui';

import 'package:flutter_application_1/features/semester/domain/entities/semester_information.dart';
import 'package:flutter_application_1/features/semester/domain/entities/subject_item_details.dart';

class SubjectItemsDetailsRepository {
  SubjectItemsDetailsRepository._internal();
  static final SubjectItemsDetailsRepository _instance =
      SubjectItemsDetailsRepository._internal();

  factory SubjectItemsDetailsRepository() {
    return _instance;
  }

  Future<SemesterInformation> getSemesterInformation() async {
    await Future.delayed(const Duration(seconds: 2));
    return SemesterInformation(
      semesterGrade: 88,
      subjectItemsWithDetails: [
        SubjectItemDetails(
          title: 'PLATAFORMAS MÓVILES',
          score: 87,
          iconPath: 'assets/icons/mobile.png',
          color: const Color(0xFFFCB700),
          professor: 'Ing. Percy Tomicha',
          credits: 4,
          firstMidtermGrade: 85,
          secondMidtermGrade: 89,
          practicalWorkGrade: 87,
          finalTestGrade: 88,
          attendance: 90.0,
          code: "ISW-130"
        ),
        SubjectItemDetails(
          title: 'INTELIGENCIA ARTIFICIAL',
          score: 85,
          iconPath: 'assets/icons/ai.png',
          color: const Color(0xFF0E5A96),
          professor: 'Juan Pérez',
          credits: 4,
          firstMidtermGrade: 85,
          secondMidtermGrade: 89,
          practicalWorkGrade: 87,
          finalTestGrade: 88,
          attendance: 90.0,
          code: "ISW-131"
        ),
        SubjectItemDetails(
          title: 'INGENIERÍA DE SOFTWARE',
          score: 89,
          iconPath: 'assets/icons/software.png',
          color: const Color(0xFF0E5A96),
          professor: 'Juan Pérez',
          credits: 4,
          firstMidtermGrade: 85,
          secondMidtermGrade: 89,
          practicalWorkGrade: 87,
          finalTestGrade: 88,
          attendance: 90.0,
          code: "ISW-132"
        ),
        SubjectItemDetails(
          title: 'REDES DE COMPUTADORAS',
          score: 84,
          iconPath: 'assets/icons/networks.png',
          color: const Color(0xFF0E5A96),
          professor: 'Juan Pérez',
          credits: 4,
          firstMidtermGrade: 85,
          secondMidtermGrade: 89,
          practicalWorkGrade: 87,
          finalTestGrade: 88,
          attendance: 90.0,
          code: "ISW-133"
        ),
        SubjectItemDetails(
          title: 'TESIS DE GRADO I',
          score: 75,
          iconPath: 'assets/icons/thesis.png',
          color: const Color(0xFF0E5A96),
          professor: 'Juan Pérez',
          credits: 4,
          firstMidtermGrade: 85,
          secondMidtermGrade: 89,
          practicalWorkGrade: 87,
          finalTestGrade: 88,
          attendance: 90.0,
          code: "ISW-134"
        ),
      ],
    );
  }
}
