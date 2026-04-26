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
      padding: EdgeInsets.symmetric(vertical: 8),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4)
          )
        ]
      ),
      child: Column(
        children: [
          Text(
            "SEMESTRE ${semesterNumber == 1 ? "I" : "II"} - $semesterAge",
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22),
          ),
          Text(
            "Promedio General:${semesterGrade.round()}/100",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)
          )
        ],
      ),
    );
  }
}
