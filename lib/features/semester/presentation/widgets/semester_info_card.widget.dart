import 'package:flutter/material.dart';

class SemesterInfoCard extends StatelessWidget {
  final double semesterGrade;
  final int semesterNumber;
  final int semesterAge;

  const SemesterInfoCard({
    super.key,
    required this.semesterNumber,
    required this.semesterAge,
    required this.semesterGrade,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      color: Colors.white,
      child: Column(
        spacing: 8,
        children: [
          Text(
            "SEMESTRE ${semesterNumber == 1 ? "I" : "II"}",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
