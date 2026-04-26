import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/component/header_card.dart';
import 'package:flutter_application_1/features/semester/domain/entities/semester_information.dart';
import 'package:flutter_application_1/features/semester/infrastructure/subject_items_details_repository.dart';
import 'package:flutter_application_1/features/semester/presentation/widgets/expandable_subject_card.widget.dart';
import 'package:flutter_application_1/features/semester/presentation/widgets/semester_info_card.widget.dart';

class SemesterPage extends StatelessWidget {
  SemesterPage({super.key});
  final subjectDetailsRepository = SubjectItemsDetailsRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF2F3),
      body: Column(
        children: [
          const HeaderCard(bottomPadding: 70),

          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -40),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: FutureBuilder<SemesterInformation>(
                    future: subjectDetailsRepository.getSemesterInformation(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            "Hubo un error al obtener la informacion",
                          ),
                        );
                      }

                      final semesterInformation = snapshot.data!;
                      final subjects =
                          semesterInformation.subjectItemsWithDetails;

                      return Column(
                        spacing: 8,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: SemesterInfoCard(
                              semesterNumber: 1,
                              semesterAge: 2026,
                              semesterGrade: semesterInformation.semesterGrade,
                            ),
                          ),

                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              itemCount: subjects.length,
                              itemBuilder: (context, index) {
                                final subject = subjects[index];
                                return ExpandableSubjectCard(item: subject);
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
