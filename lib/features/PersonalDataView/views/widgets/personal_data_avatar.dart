import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../home/manger/user_cubit/user_cubit.dart';
import '../../../home/manger/user_cubit/user_states.dart';
class PersonalDataAvatar extends StatelessWidget {
  const PersonalDataAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: BlocBuilder<UserCubit, UserState>(

        builder: (context, state) {

          String firstLetter = "U";

          if (state is UserSuccess) {

            firstLetter =
                state.model.user.name
                    .trim()
                    .characters
                    .first
                    .toUpperCase();
          }

          return Container(

            width: 90.w,
            height: 90.h,

            decoration: BoxDecoration(

              shape: BoxShape.circle,

              gradient: const LinearGradient(

                begin: Alignment.topLeft,
                end: Alignment.bottomRight,

                colors: [
                  Color(0xff2D6B25),
                  Color(0xffAFEC70),
                ],
              ),

              boxShadow: [

                BoxShadow(
                  color: const Color(0xff2D6B25)
                      .withOpacity(0.25),

                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: Center(

              child: Text(

                firstLetter,

                style:
                GoogleFonts.ibmPlexSansArabic(

                  fontSize: 24.sp,

                  fontWeight:
                  FontWeight.bold,

                  color: Colors.white,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}