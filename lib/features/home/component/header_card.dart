import 'package:flutter/material.dart';

class HeaderCard extends StatelessWidget {
  const HeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      decoration: const BoxDecoration(
        color: Color(0xFF0B4E84),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        gradient: LinearGradient(
          colors: [
            Color(0xFF0C4E83),
            Color(0xFF0A3E6C),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'UCB - Portal Académico',
              // style: GoogleFonts.montserrat(
              //   fontSize: 27,
              //   color: Colors.white,
              //   fontWeight: FontWeight.w700,
              //   letterSpacing: 0.1,
              //   shadows: const [Shadow(blurRadius: 2, color: Colors.black45)],
              // ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFD2B565), width: 2),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/ucb_logo.png'),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x66000000),
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nombre del Estudiante:',
                      // style: GoogleFonts.montserrat(
                      //   color: Colors.white,
                      //   fontSize: 14,
                      //   fontWeight: FontWeight.w500,
                      // ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      'ALEJANDRO TORRES C.',
                      // style: GoogleFonts.montserrat(
                      //   color: Colors.white,
                      //   fontSize: 24,
                      //   height: 1.05,
                      //   fontWeight: FontWeight.w800,
                      // ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Carrera: ingeniería de Sistemas',
                      // style: GoogleFonts.montserrat(
                      //   color: Colors.white,
                      //   fontSize: 13.5,
                      //   fontWeight: FontWeight.w500,
                      // ),
                    ),
                    Text(
                      '9° Semestre | Registro: 10456',
                      // style: GoogleFonts.montserrat(
                      //   color: Colors.white,
                      //   fontSize: 13.5,
                      //   fontWeight: FontWeight.w500,
                      // ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}