import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../../../../core/theme/app_colors.dart';
import '../../manger/video_cubit/video_cubit.dart';
import '../../manger/video_cubit/video_state.dart';
class UniversityVideoCard extends StatelessWidget {
  const UniversityVideoCard({super.key});
  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (_) => VideoCubit()
        ..initVideo(
          "assets/videos/mov_bbb.mp4",
        ),

      child: BlocBuilder<VideoCubit, VideoState>(
        builder: (context, state) {

          final cubit = VideoCubit.get(context);

          if (state is VideoLoading) {

            return Container(
              height: 260.h,

              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(28.r),
              ),

              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(28.r),

              border: Border.all(
                color: const Color(0xffF3F4F6),
              ),
            ),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Stack(
                  alignment: Alignment.center,

                  children: [

                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(28.r),
                        topRight: Radius.circular(28.r),
                      ),

                      child: AspectRatio(
                        aspectRatio:
                        cubit.controller.value.aspectRatio,

                        child: VideoPlayer(
                          cubit.controller,
                        ),
                      ),
                    ),

                    /// DARK OVERLAY
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(28.r),
                            topRight: Radius.circular(28.r),
                          ),

                          color: Colors.black.withOpacity(
                            0.15,
                          ),
                        ),
                      ),
                    ),

                    if (!cubit.controller.value.isPlaying)
                      GestureDetector(
                        onTap: () {
                          cubit.playPause();
                        },

                        child: Container(
                          width: 80.w,
                          height: 80.h,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            color: Colors.white.withOpacity(
                              0.25,
                            ),

                            border: Border.all(
                              color: Colors.white70,
                            ),
                          ),

                          child: Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 50.sp,
                          ),
                        ),
                      ),

                    if (cubit.controller.value.isPlaying)
                      Positioned.fill(
                        child: GestureDetector(
                          onTap: () {
                            cubit.playPause();
                          },
                        ),
                      ),

                    Positioned(
                      top: 16.h,
                      left: 16.w,

                      child: GestureDetector(
                        onTap: () {
                          cubit.toggleVolume();
                        },

                        child: Container(
                          width: 42.w,
                          height: 42.h,

                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(
                              0.35,
                            ),

                            shape: BoxShape.circle,
                          ),

                          child: Icon(
                            cubit.isMuted
                                ? Icons.volume_off
                                : Icons.volume_up_outlined,

                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      right: 16.w,
                      bottom: 24.h,

                      child: Text(
                        "${_formatDuration(cubit.controller.value.position)} / "
                            "${_formatDuration(cubit.controller.value.duration)}",

                        style:
                        GoogleFonts.ibmPlexSansArabic(
                          color: Colors.white,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    Positioned(
                      left: 16.w,
                      bottom: 24.h,

                      child: Icon(
                        Icons.fullscreen,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),

                    Positioned(
                      right: 16.w,
                      left: 16.w,
                      bottom: 10.h,

                      child: ClipRRect(
                        borderRadius:
                        BorderRadius.circular(100.r),

                        child: LinearProgressIndicator(
                          value:
                          cubit.controller.value.duration
                              .inSeconds ==
                              0
                              ? 0
                              : cubit.controller.value.position
                              .inSeconds /
                              cubit.controller.value.duration
                                  .inSeconds,

                          minHeight: 5.h,

                          backgroundColor:
                          Colors.white.withOpacity(
                            0.3,
                          ),

                          valueColor:
                          const AlwaysStoppedAnimation(
                            Color(0xffAFEC70),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.all(20.w),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(
                        "إزاي تختار كليتك بناءً على سوق العمل؟",

                        textDirection:
                        TextDirection.rtl,

                        style:
                        GoogleFonts.ibmPlexSansArabic(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w700,
                          color:
                          AppColors.primaryDark,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Text(
                        "دليلك لمعرفة أفضل التخصصات المطلوبة.",

                        textDirection:
                        TextDirection.rtl,

                        style:
                        GoogleFonts.ibmPlexSansArabic(
                          fontSize: 14.sp,
                          color:
                          AppColors.onSubTextTab,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatDuration(Duration duration) {

    String twoDigits(int n) =>
        n.toString().padLeft(2, '0');

    final minutes =
    twoDigits(duration.inMinutes.remainder(60));

    final seconds =
    twoDigits(duration.inSeconds.remainder(60));

    return "$minutes:$seconds";
  }
}