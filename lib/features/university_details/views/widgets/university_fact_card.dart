import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class FactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const FactCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FBFD),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(color: Color(0xFFE8F5E9), shape: BoxShape.circle),
              child: Icon(icon, color: const Color(0xFF4CAF50), size: 24),
            ),
            const SizedBox(height: 10),
            Text(title, style: GoogleFonts.ibmPlexSansArabic(fontSize: 12.sp, color: Colors.grey), textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(value, style: GoogleFonts.ibmPlexSansArabic(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
          ],
        ),
      ),
    );
  }
}
