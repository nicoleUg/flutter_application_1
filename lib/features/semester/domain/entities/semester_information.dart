import 'package:flutter_application_1/features/semester/domain/entities/subject_item_details.dart';

class SemesterInformation {
  final List<SubjectItemDetails> subjectItemsWithDetails;
  final double semesterGrade;

  const SemesterInformation({required this.semesterGrade, required this.subjectItemsWithDetails});
}