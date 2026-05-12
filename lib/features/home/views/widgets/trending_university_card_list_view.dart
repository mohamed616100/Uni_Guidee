import 'package:bloc_statemanagement/features/home/views/widgets/trending_university_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TrendingUniversityCardListView extends StatelessWidget {
  const TrendingUniversityCardListView({super.key, required this.university});
  final List university;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 157.h,
      child: ListView.builder(
        itemBuilder: (context,index){
          final item = university[index];
        return Padding(
          padding: const EdgeInsets.only(
            right: 25,
            left: 25,
          ),
          child: TrendingUniversityCard(
            title: item.name,
            image: item.avatarUrl,
            rate: item.worldRanking,
          ),
        );
      },itemCount: university.length,scrollDirection: Axis.horizontal,),
    );
  }
}
