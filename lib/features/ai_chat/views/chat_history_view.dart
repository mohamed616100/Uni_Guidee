import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../manager/chat_cubit.dart';
import '../manager/chat_states.dart';
import 'chat_view.dart';

class ChatHistoryView extends StatefulWidget {
  const ChatHistoryView({super.key});

  @override
  State<ChatHistoryView> createState() => _ChatHistoryViewState();
}

class _ChatHistoryViewState extends State<ChatHistoryView> {
  @override
  void initState() {
    super.initState();
    ChatCubit.get(context).loadHistory();
  }

  String _getDateLabel(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays == 0) return 'اليوم';
    if (diff.inDays == 1) return 'الأمس';
    if (diff.inDays <= 7) return 'هذا الأسبوع';
    return 'أقدم';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  Text(
                    'سجل الاستشارات',
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  IconButton(
                    onPressed: () async {
                      await ChatCubit.get(context).startNewConversation();
                      if (context.mounted) Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.add_comment_outlined,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
              ),
            ),

            // ✅ Search Field
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                height: 48.h,
                decoration: BoxDecoration(
                  color: const Color(0xffF5F5F5),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: TextField(
                  textDirection: TextDirection.rtl,
                  style: GoogleFonts.ibmPlexSansArabic(fontSize: 14.sp),
                  decoration: InputDecoration(
                    hintText: 'ابحث في المحادثات السابقة...',
                    hintTextDirection: TextDirection.rtl,
                    hintStyle: GoogleFonts.ibmPlexSansArabic(
                      color: Colors.grey.shade400,
                      fontSize: 13.sp,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey.shade400,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            Expanded(
              child: BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  if (state is! ChatHistoryLoaded) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.conversations.isEmpty) {
                    return Center(
                      child: Text(
                        'لا توجد محادثات سابقة',
                        style: GoogleFonts.ibmPlexSansArabic(
                          color: Colors.grey,
                        ),
                      ),
                    );
                  }

                  // ✅ Group by date
                  final grouped = <String, List<int>>{};
                  for (int i = 0; i < state.conversations.length; i++) {
                    final label = _getDateLabel(
                      state.conversations[i].createdAt,
                    );
                    grouped.putIfAbsent(label, () => []).add(i);
                  }

                  return ListView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    children: grouped.entries.map((entry) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            child: Text(
                              entry.key,
                              style: GoogleFonts.ibmPlexSansArabic(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ),
                          ...entry.value.map((index) {
                            final conv = state.conversations[index];
                            return Dismissible(
                              key: Key(conv.id),
                              direction: DismissDirection.startToEnd,
                              onDismissed: (_) {
                                ChatCubit.get(context)
                                    .deleteConversation(conv.id);
                              },
                              background: Container(
                                alignment: Alignment.centerLeft,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(16.r),
                                ),
                                child: Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                  size: 24.sp,
                                ),
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  ChatCubit.get(context)
                                      .loadConversation(conv);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider.value(
                                        value: ChatCubit.get(context),
                                        child: const ChatView(),
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  padding: EdgeInsets.all(14.w),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(
                                      color: Colors.grey.shade200,
                                    ),
                                  ),
                                  child: Row(
                                    textDirection: TextDirection.rtl,
                                    children: [
                                      Container(
                                        width: 40.w,
                                        height: 40.h,
                                        decoration: BoxDecoration(
                                          color: const Color(0xffEEF5E3),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.smart_toy_outlined,
                                          color: AppColors.primaryDark,
                                          size: 20.sp,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              conv.title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textDirection: TextDirection.rtl,
                                              style:
                                              GoogleFonts.ibmPlexSansArabic(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.primaryDark,
                                              ),
                                            ),
                                            SizedBox(height: 4.h),
                                            Text(
                                              conv.messages.isNotEmpty
                                                  ? conv.messages.last.content
                                                  .substring(
                                                0,
                                                conv.messages.last
                                                    .content
                                                    .length >
                                                    50
                                                    ? 50
                                                    : conv.messages.last
                                                    .content.length,
                                              )
                                                  : '',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textDirection: TextDirection.rtl,
                                              style:
                                              GoogleFonts.ibmPlexSansArabic(
                                                fontSize: 12.sp,
                                                color: Colors.grey.shade500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        '${conv.createdAt.hour}:${conv.createdAt.minute.toString().padLeft(2, '0')}',
                                        style: GoogleFonts.ibmPlexSansArabic(
                                          fontSize: 11.sp,
                                          color: Colors.grey.shade400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await ChatCubit.get(context).startNewConversation();
          if (context.mounted) Navigator.pop(context);
        },
        backgroundColor: AppColors.primaryDark,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}