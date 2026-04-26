import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/home/component/header_card.dart';
import 'package:flutter_application_1/features/semester/domain/entities/subject_item_details.dart';
import 'package:flutter_application_1/features/semester/infrastructure/subject_items_details_repository.dart';

class SemesterPage extends StatelessWidget {
  SemesterPage({super.key});
  final subjectDetailsRepository = SubjectItemsDetailsRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF2F3),
      body: Column(
        children: [
          const HeaderCard(bottomPadding: 80),
          const SizedBox(height: 20),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: FutureBuilder<List<SubjectItemDetails>>(
                  future: subjectDetailsRepository.getSubjectItemsDetails(),
                  builder: (context, snapshot) {
                    if(snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    else if(snapshot.hasError) {
                      return Center(child: Text("Hubo un error al obtener la informacion"));
                    }
                    
                    final subjects = snapshot.data!;

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: subjects.length,
                      itemBuilder: (context, index) {
                        final subject = subjects[index];
                        return Text(subject.title);
                      },
                    );
                  }
                )
              ),
            ),
          ),
        ],
      ),
    );
  }
}
