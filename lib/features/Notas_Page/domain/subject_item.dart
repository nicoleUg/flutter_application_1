import 'package:flutter/material.dart';
import 'scrore_row.dart';

class SubjectItem {
  final String title;
  final String? code;
  final int score;
  final String iconPath;
  final Color color;
  final bool expanded;
  final String? teacher;
  final int? credits;
  final int? finalScore;
  final bool? approved;
  final List<ScoreRow>? partials;
  final String? attendance;

  SubjectItem({
    required this.title,
    required this.iconPath,
    required this.color,
    this.code,
    this.score = 0,
    this.expanded = false,
    this.teacher,
    this.credits,
    this.finalScore,
    this.approved,
    this.partials,
    this.attendance,
  });
}
