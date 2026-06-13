import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../result_ofunvsearch/data/model/un_model.dart';
import 'university_fact_card.dart';

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key, required this.university});
  final UniversityModel university;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'عن الجامعة',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF004D40),
            ),
          ),
          SizedBox(height: 12),
          Text(
              university.publicSummary,
            style: TextStyle(color: Colors.black87, height: 1.6, fontSize: 15),
          ),
          SizedBox(height: 28),
          Text(
            'أرقام وحقائق',
            style: GoogleFonts.ibmPlexSansArabic(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF004D40),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              FactCard(icon: Icons.emoji_events_outlined, title: 'التصنيف العالمي', value: university.worldRanking),
              SizedBox(width: 12.w),
              FactCard(icon: Icons.calendar_today_outlined, title: 'سنة التأسيس', value: university.foundationDate.toString()),
              SizedBox(width: 12.w),
              FactCard(icon: Icons.people_outline, title: 'عدد الطلاب', value: university.studentsCount.toString()),
            ],
          ),
        ],
      ),
    );
  }
}
