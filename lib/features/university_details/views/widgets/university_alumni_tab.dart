import 'package:bloc_statemanagement/features/university_details/manager/university_life_cubit/university_life_cubit.dart';
import 'package:bloc_statemanagement/features/university_details/manager/university_life_cubit/university_life_states.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../manager/graduates_cubit/graduates_cubit.dart';
import '../../manager/graduates_cubit/graduates_states.dart';

class AlumniTab extends StatelessWidget {
  const AlumniTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Text(
                'قصص نجاح',

                style:
                GoogleFonts.ibmPlexSansArabic(

                  fontSize: 20,

                  fontWeight:
                  FontWeight.bold,

                  color:
                  const Color(0xFF004D40),
                ),
              ),

              const SizedBox(width: 8),

              const Text(
                '🌟',
                style:
                TextStyle(fontSize: 18),
              ),
            ],
          ),

          const SizedBox(height: 16),

          BlocBuilder<
              GraduatesCubit,
              GraduatesState>(

            builder: (context, state) {

              if (state
              is GraduatesLoading) {

                return const Center(
                  child:
                  CircularProgressIndicator(),
                );
              }

              if (state
              is GraduatesError) {

                return Center(
                  child:
                  Text(state.error),
                );
              }

              if (state
              is GraduatesSuccess) {

                if (state.graduates
                    .isEmpty) {

                  return Center(

                    child: Text(

                      'لا يوجد خريجون بارزون',

                      style:
                      GoogleFonts.ibmPlexSansArabic(
                        color: Colors.grey,
                      ),
                    ),
                  );
                }

                return ListView.separated(

                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount:
                  state.graduates.length,

                  separatorBuilder:
                      (_, __) =>
                  const SizedBox(
                    height: 12,
                  ),

                  itemBuilder:
                      (_, index) {

                    final grad =
                    state.graduates[index];

                    return _buildAlumniCard(

                      name:
                      grad.popularName,

                      description: '',

                      batch:
                      grad.graduationYear,

                      imageUrl:
                      grad.avatar,
                    );
                  },
                );
              }

              return const SizedBox();
            },
          ),

          const SizedBox(height: 32),

          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Row(
                children: [

                  Text(
                    'الحياة الجامعية',

                    style:
                    GoogleFonts.ibmPlexSansArabic(

                      fontSize: 20,

                      fontWeight:
                      FontWeight.bold,

                      color:
                      const Color(0xFF004D40),
                    ),
                  ),

                  const SizedBox(width: 8),

                  const Text(
                    '📸',
                    style:
                    TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          _buildGallery(context),

          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildAlumniCard({

    required String name,

    required String description,

    required String batch,

    required String imageUrl,
  }) {

    return Container(

      padding:
      const EdgeInsets.all(12),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color: Colors.grey.shade100,
        ),

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withValues(
              alpha: 0.02,
            ),

            blurRadius: 10,

            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(

        children: [

          Container(

            height: 60,

            width: 60,

            decoration:
            const BoxDecoration(
              shape: BoxShape.circle,
            ),

            child: ClipOval(

              child: imageUrl.isNotEmpty

                  ? CachedNetworkImage(

                imageUrl: imageUrl,

                fit: BoxFit.cover,

                placeholder:
                    (_, __) {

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

                    Icons.person,

                    color: Colors.grey,
                  );
                },
              )

                  : const Icon(
                Icons.person,
                color: Colors.grey,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  name,

                  style: const TextStyle(

                    fontSize: 16,

                    fontWeight:
                    FontWeight.bold,

                    color:
                    Color(0xFF004D40),
                  ),
                ),

                if (description.isNotEmpty)

                  Text(

                    description,

                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),

                    maxLines: 1,

                    overflow:
                    TextOverflow.ellipsis,
                  ),

                const SizedBox(height: 6),

                Container(

                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),

                  decoration: BoxDecoration(

                    color:
                    Colors.grey.shade100,

                    borderRadius:
                    BorderRadius.circular(8),
                  ),

                  child: Text(

                    batch,

                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGallery(
      BuildContext context,
      ) {

    return BlocBuilder<
        UniversityLifeCubit,
        UniversityLifeState>(

      builder: (context, state) {

        if (state
        is UniversityLifeLoading) {

          return Row(

            children: [

              Expanded(
                child:
                _shimmerImage(332),
              ),

              const SizedBox(width: 12),

              Expanded(

                child: Column(

                  children: [

                    _shimmerImage(140),

                    const SizedBox(height: 12),

                    _shimmerImage(180),
                  ],
                ),
              ),
            ],
          );
        }

        if (state
        is UniversityLifeError) {

          return Center(
            child: Text(state.error),
          );
        }

        if (state
        is UniversityLifeSuccess) {

          if (state.universityLife
              .isEmpty) {

            return Center(

              child: Text(

                "لا يوجد حياة جامعية",

                style:
                GoogleFonts.ibmPlexSansArabic(

                  color: Colors.grey,

                  fontSize: 16,
                ),
              ),
            );
          }

          final images =
              state.universityLife;

          return Row(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Expanded(

                child:
                _buildGalleryImage(

                  images[0].imageUrl,

                  332,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(

                child: Column(

                  children: [

                    if (images.length > 1)

                      _buildGalleryImage(
                        images[1].imageUrl,
                        140,
                      ),

                    if (images.length > 1)
                      const SizedBox(
                        height: 12,
                      ),

                    if (images.length > 2)

                      _buildGalleryImage(
                        images[2].imageUrl,
                        180,
                      ),
                  ],
                ),
              ),
            ],
          );
        }

        return const SizedBox();
      },
    );
  }

  Widget _buildGalleryImage(
      String image,
      double height,
      ) {

    return ClipRRect(

      borderRadius:
      BorderRadius.circular(20),

      child: CachedNetworkImage(

        imageUrl: image,

        height: height,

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

              height: height,

              color: Colors.white,
            ),
          );
        },

        errorWidget:
            (_, __, ___) {

          return Container(

            height: height,

            color:
            const Color(0xffEEF5E3),

            child: Column(

              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                Icon(

                  Icons.image_outlined,

                  color:
                  Colors.grey.shade400,

                  size: 32,
                ),

                const SizedBox(height: 8),

                Text(

                  "صورة جامعية",

                  style: TextStyle(

                    color:
                    Colors.grey.shade400,

                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _shimmerImage(
      double height,
      ) {

    return Shimmer.fromColors(

      baseColor:
      Colors.grey.shade300,

      highlightColor:
      Colors.grey.shade100,

      child: Container(

        height: height,

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
          BorderRadius.circular(20),
        ),
      ),
    );
  }
}