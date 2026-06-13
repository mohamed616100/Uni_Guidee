import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/functions/custom_navigation.dart';
import '../../../core/helper/cache/cache_helper.dart';
import '../../../core/theme/app_colors.dart';
import '../../PersonalDataView/views/personal_data_view.dart';
import '../../home/manger/user_cubit/user_cubit.dart';
import '../../home/manger/user_cubit/user_states.dart';
import '../../layout_view/manager/nav_cubit.dart';
import '../../password/views/pass_view.dart';
import 'widgets/logout_button.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/profile_badge.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_info.dart';
import 'widgets/profile_item.dart';
import 'widgets/profile_section_title.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBackground,
      body: SafeArea(
        child: BlocBuilder<UserCubit, UserState>(
          builder: (context, state) {
            if (state is UserLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is UserError) {
              return Center(child: Text(state.error));
            }
            if (state is UserSuccess) {
              final user = state.model;
              // ✅ بيتقرأ في كل rebuild
              final educationType = CacheHelper().getData(
                key: "type_${user.user.id}",
              ) ?? "";

              return SingleChildScrollView(
                controller: NavCubit.get(context).profileController,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25.w),
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),
                      const ProfileHeader(),
                      SizedBox(height: 19.h),
                      Divider(color: Colors.grey.shade300),
                      SizedBox(height: 19.h),
                      ProfileAvatar(),
                      SizedBox(height: 16.h),
                      ProfileInfo(
                        name: user.user.name,
                        email: user.user.email,
                      ),
                      SizedBox(height: 12.h),
                      ProfileBadge(
                        title: educationType == "science"
                            ? "طالب - علمي"
                            : "طالب - أدبي",
                      ),
                      SizedBox(height: 40.h),
                      const ProfileSectionTitle(title: "إعدادات الحساب"),
                      SizedBox(height: 16.h),
                      InkWell(
                        onTap: () async {
                          final updated = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PersonalDataView(
                                name: user.user.name,
                                email: user.user.email,
                                educationType: educationType,
                              ),
                            ),
                          );
                          if (updated == true && context.mounted) {
                            setState(() {});
                          }
                        },
                        child: const ProfileItem(
                          icon: Icons.person_outline,
                          title: "البيانات الشخصية",
                        ),
                      ),
                      SizedBox(height: 16.h),
                      InkWell(
                        onTap: (){
                          customPush(context, const PassView());
                        },
                        child: const ProfileItem(
                          icon: Icons.shield_outlined,
                          title: "الأمان وكلمة المرور",
                        ),
                      ),
                      SizedBox(height: 30.h),
                      const ProfileSectionTitle(title: "الدعم والمساعدة"),
                      SizedBox(height: 16.h),
                      const ProfileItem(
                        icon: Icons.headset_mic_outlined,
                        title: "تواصل مع الدعم",
                        iconColor: Colors.green,
                        iconBg: Color(0xffE9FFF1),
                      ),
                      SizedBox(height: 30.h),
                      const LogoutButton(),
                      SizedBox(height: 30.h),
                      const Text(
                        "تطبيق جامعتي\nV.1.0.0",
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}