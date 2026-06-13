import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../../result_ofunvsearch/data/model/un_model.dart';

class UniversityHeader extends StatelessWidget {

  final bool isCompact;

  final int selectedTabIndex;

  final VoidCallback onBack;

  final VoidCallback onLogoClick;

  final UniversityModel university;

  const UniversityHeader({
    super.key,
    required this.isCompact,
    required this.selectedTabIndex,
    required this.onBack,
    required this.onLogoClick,
    required this.university,
  });

  @override
  Widget build(BuildContext context) {

    return isCompact

        ? _buildCompactHeader(context)

        : _buildLargeHeader(context);
  }

  Widget _buildLargeHeader(
      BuildContext context,
      ) {

    return Stack(

      clipBehavior: Clip.none,

      children: [

        ClipRRect(

          child: CachedNetworkImage(

            imageUrl:
            university.backgroundImageUrl,

            height: 220.h,

            width: double.infinity,

            fit: BoxFit.cover,

            placeholder:
                (context, url) {

              return Shimmer.fromColors(

                baseColor:
                Colors.grey.shade300,

                highlightColor:
                Colors.grey.shade100,

                child: Container(
                  color: Colors.white,
                ),
              );
            },

            errorWidget:
                (_, __, ___) {

              return Container(
                color: Colors.grey.shade200,
              );
            },
          ),
        ),

        Positioned(

          top: 40,

          right: 16,

          child: Container(

            decoration: BoxDecoration(

              color:
              Colors.white.withOpacity(
                0.3,
              ),

              shape: BoxShape.circle,
            ),

            child: IconButton(

              icon: const Icon(

                Icons.arrow_forward,

                color: Colors.white,

                size: 24,
              ),

              onPressed: onBack,
            ),
          ),
        ),

        Positioned(

          bottom: -45.h,

          right: 16.w,

          child: _buildUniversityLogo(),
        ),
      ],
    );
  }

  Widget _buildCompactHeader(
      BuildContext context,
      ) {

    return Container(

      padding: EdgeInsets.only(

        top: 40.h,

        left: 16.w,

        right: 16.w,

        bottom: 8.h,
      ),

      child: Column(

        children: [

          Align(

            alignment: Alignment.topRight,

            child: IconButton(

              icon: const Icon(

                Icons.arrow_forward,

                color: Color(0xFF004D40),
              ),

              onPressed: onLogoClick,
            ),
          ),

          Row(

            children: [

              Expanded(

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      university.name,

                      maxLines: 2,

                      overflow:
                      TextOverflow.ellipsis,

                      style:
                      GoogleFonts.ibmPlexSansArabic(

                        fontSize: 18.sp,

                        fontWeight:
                        FontWeight.bold,

                        color:
                        const Color(
                          0xFF004D40,
                        ),
                      ),
                    ),

                    SizedBox(height: 4.h),

                    Row(

                      children: [

                        Icon(

                          Icons.location_on_outlined,

                          size: 14.sp,

                          color: Colors.grey,
                        ),

                        SizedBox(width: 4.w),

                        Expanded(

                          child: Text(

                            university.location,

                            maxLines: 3,

                            overflow:
                            TextOverflow.ellipsis,

                            style:
                            GoogleFonts.ibmPlexSansArabic(

                              color: Colors.grey,

                              fontSize: 13.sp,
                            ),
                          ),
                        ),

                        SizedBox(width: 8.w),

                        Container(

                          width: 1.w,

                          height: 12.h,

                          color:
                          Colors.grey.shade300,
                        ),

                        SizedBox(width: 8.w),

                        Flexible(

                          child: Text(

                            university.type,

                            maxLines: 1,

                            overflow:
                            TextOverflow.ellipsis,

                            style:
                            GoogleFonts.ibmPlexSansArabic(

                              color: Colors.grey,

                              fontSize: 13.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              _buildUniversityLogo(
                size: 70,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUniversityLogo({
    double size = 110,
  }) {

    return Container(

      padding:
      const EdgeInsets.all(8),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(24),

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(
              0.06,
            ),

            blurRadius: 20,

            spreadRadius: 2,

            offset: const Offset(
              0,
              8,
            ),
          ),
        ],
      ),

      child: ClipRRect(

        borderRadius:
        BorderRadius.circular(16),

        child: CachedNetworkImage(

          imageUrl:
          university.avatarUrl,

          height: size.h,

          width: size.w,

          fit: BoxFit.contain,

          placeholder:
              (context, url) {

            return Shimmer.fromColors(

              baseColor:
              Colors.grey.shade300,

              highlightColor:
              Colors.grey.shade100,

              child: Container(
                color: Colors.white,
              ),
            );
          },

          errorWidget:
              (_, __, ___) {

            return const Icon(
              Icons.account_balance,
            );
          },
        ),
      ),
    );
  }
}