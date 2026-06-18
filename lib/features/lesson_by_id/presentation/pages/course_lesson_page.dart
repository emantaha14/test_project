import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_loading_widget.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/home/widgets/course_chapters_widgets/course_chapters_app_bar.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/lesson_by_id/lesson_by_id_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/quiz_by_id/quiz_by_id_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/pages/quiz_page.dart';
import 'package:pop_course/features/lesson_by_id/presentation/pages/video_page.dart';
import '../../../../../../../config/constants/strings_manager.dart';
import '../../../../core/app/di.dart';
import '../../../buy_course_section/data/models/full_course_by_id_model.dart';
import '../../../buy_course_section/presentation/cubit/full_course_by_id_cubit.dart';
import 'attachments_page.dart';

class CourseLessonPage extends StatefulWidget {
  final Data data;
  final int lessonIndex;
  final int chapterIndex;
  final String lessonId;

  const CourseLessonPage(
      {super.key,
      required this.lessonId,
      required this.data,
      required this.lessonIndex,
      required this.chapterIndex});

  @override
  State<CourseLessonPage> createState() => _CourseLessonPageState();
}

class _CourseLessonPageState extends State<CourseLessonPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    context.read<LessonByIdCubit>().getLessonById(lessonId: widget.lessonId);
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson =
        widget.data.chapters[widget.chapterIndex].lessons[widget.lessonIndex];
    return BlocBuilder<LessonByIdCubit, LessonByIdState>(
      builder: (context, state) {
        return Scaffold(
            appBar: CourseChaptersAppBar(
              title: lesson.title,
              image: lesson.imageUrl,
              onPressed: () {
                context
                    .read<FullCourseByIdCubit>()
                    .getFullCourseById(id: widget.data.id);
                Navigator.maybePop(context);
              },
            ),
            body: state is LessonByIdSuccessState
                ? Column(
                    children: [
                      DefaultSizedBox.vertical(22.h),
                      Container(
                        color: Colors.white,
                        child: TabBar(
                          controller: _tabController,
                          labelStyle: getSemiBoldStyle(
                              color: ColorManager.primary, fontSize: 18.sp),
                          unselectedLabelStyle: getMediumStyle(
                              color: ColorManager.black, fontSize: 18.sp),
                          dividerColor: ColorManager.white,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                  width: 3.w, color: ColorManager.primary),
                            ),
                          ),
                          tabs: const [
                            Tab(text: AppStrings.video),
                            Tab(text: AppStrings.quiz),
                            Tab(text: AppStrings.attachments),
                          ],
                        ),
                      ),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            VideoPage(
                              lessonId: state.lessonByIdResponse.data.id,
                              otp: state
                                      .lessonByIdResponse.data.videoData?.otp ??
                                  '',
                              playBackInfo: state.lessonByIdResponse.data
                                      .videoData?.playbackInfo ??
                                  '',
                              title: state.lessonByIdResponse.data.title,
                              description:
                                  state.lessonByIdResponse.data.description,
                              courseData: widget.data,
                            ),
                            QuizPage(
                              quizzes: state.lessonByIdResponse.data.quizzes,
                            ),
                            AttachmentsPage(
                                attachments:
                                    state.lessonByIdResponse.data.attachments),
                          ],
                        ),
                      ),
                    ],
                  )
                : state is LessonByIdErrorState
                    ? Center(child: ErrorText(text: state.failure.error))
                    : state is LessonByIdLoadingState
                        ? const DefaultLoadingWidget()
                        : Container());
      },
    );
  }
}
