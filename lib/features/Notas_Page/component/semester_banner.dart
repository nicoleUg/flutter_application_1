import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SemesterBanner extends StatelessWidget {
  const SemesterBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE6E6E6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'SEMESTRE I - 2026',
            style: GoogleFonts.montserrat(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF111111),
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Promedio General: 88 / 100',
            style: GoogleFonts.montserrat(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF222222),
            ),
          ),
        ],
      ),
    );
  }
}