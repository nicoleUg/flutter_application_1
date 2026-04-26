import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/semester/domain/entities/subject_item_details.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpandableSubjectCard extends StatefulWidget {
  final SubjectItemDetails item;

  const ExpandableSubjectCard({super.key, required this.item});

  @override
  State<ExpandableSubjectCard> createState() => _ExpandableSubjectCardState();
}

class _ExpandableSubjectCardState extends State<ExpandableSubjectCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0X22000000),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),

        child: isExpanded
            ? buildExpandedSubjectCard()
            : buildNormalSubjectCard(),
      ),
    );
  }

  Widget buildNormalSubjectCard() {
    return Column(
      children: [
        Row(
          children: [
            buildIcon(),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.item.title,
                style: GoogleFonts.montserrat(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              '${widget.item.score}/100',
              style: GoogleFonts.montserrat(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        buildProgressIndicator(),
      ],
    );
  }

  Widget buildExpandedSubjectCard() {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            buildIcon(),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    widget.item.title,
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(widget.item.code, style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          "Docente: ${widget.item.professor} | Creditos: ${widget.item.credits}",
          style: TextStyle(fontSize: 16),
        ),

        const SizedBox(height: 20),

        Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 16, color: Colors.black),
            children: [
              TextSpan(
                text: "Nota final: ${widget.item.score} / 100 ",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: widget.item.score < 60 ? "(Reprobado)" : "(Aprobado)",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: widget.item.score < 60 ? Colors.red : Colors.green,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 6),

        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: widget.item.score / 100,
            minHeight: 7,
            backgroundColor: const Color(0xFFE8E8E8),
            color: const Color(0xFF0B4E84),
          ),
        ),

        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE8E8E8)),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Parcial 1:", style: TextStyle(fontSize: 16, fontWeight: .w500)),
                    Text(
                      "${widget.item.firstMidtermGrade}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
          
              Divider(
                color: Colors.black.withValues(alpha: 0.2),
                thickness: 1,
                height: 4,
              ),
          
              Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Parcial 2:", style: TextStyle(fontSize: 16, fontWeight: .w500)),
                    Text(
                      "${widget.item.secondMidtermGrade}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
          
              Divider(
                color: Colors.black.withValues(alpha: 0.2),
                thickness: 1,
                height: 4,
              ),
          
              Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Trabajos Practicos:", style: TextStyle(fontSize: 16, fontWeight: .w500)),
                    Text(
                      "${widget.item.practicalWorkGrade}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
          
              Divider(
                color: Colors.black.withValues(alpha: 0.2),
                thickness: 1,
                height: 4,
              ),
          
              Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Examen Final:", style: TextStyle(fontSize: 16, fontWeight: .w500)),
                    Text(
                      "${widget.item.finalTestGrade}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
          
              Divider(
                color: Colors.black.withValues(alpha: 0.2),
                thickness: 1,
                height: 4,
              ),
          
              Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text("Asistencia:", style: TextStyle(fontSize: 16, fontWeight: .w500)),
                    Text(
                      "${widget.item.attendance.round()}%",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildIcon() {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        color: widget.item.color,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Image.asset(widget.item.iconPath, color: Colors.white),
      ),
    );
  }

  Widget buildProgressIndicator() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: LinearProgressIndicator(
        value: widget.item.score / 100,
        minHeight: 7,
        backgroundColor: const Color(0xFFE8E8E8),
        color: const Color(0xFFB9962E),
      ),
    );
  }
}
