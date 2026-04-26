import 'package:flutter_application_1/features/home/domain/subject_item.dart';

class SubjectItemDetails extends SubjectItem {
  final String professor;
  final int credits;
  final int firstMidtermGrade;
  final int secondMidtermGrade;
  final int practicalWorkGrade;
  final int finalTestGrade;
  final double attendance;
  final String code;

  SubjectItemDetails({required super.title, required super.score, required super.iconPath, required super.color, required this.professor, required this.credits, required this.firstMidtermGrade, required this.secondMidtermGrade, required this.practicalWorkGrade, required this.finalTestGrade, required this.attendance, required this.code});
}