import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/core/common_widgets/default_loading_widget.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/auth/widgets/error_text.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/quiz_by_id/quiz_by_id_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/submit_quiz/submit_quiz_cubit.dart';
import 'package:pop_course/features/lesson_by_id/presentation/widgets/empty_widget.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/app/di.dart';
import '../../data/models/lesson_by_id_model.dart';
import '../widgets/quiz_widgets/answers_list.dart';
import '../widgets/quiz_widgets/question_widget.dart';
import '../widgets/quiz_widgets/quizzes_drop_down_bottom.dart';
import '../widgets/quiz_widgets/submit_button.dart';

class QuizPage extends StatelessWidget {
  final List<Quiz> quizzes;

  const QuizPage({super.key, required this.quizzes});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<QuizByIdCubit>(),
        ),
        BlocProvider(
          create: (context) => sl<SubmitQuizCubit>(),
        ),
      ],
      child: _QuizPageContent(quizzes: quizzes),
    );
  }
}

class _QuizPageContent extends StatefulWidget {
  final List<Quiz> quizzes;

  const _QuizPageContent({required this.quizzes});

  @override
  State<_QuizPageContent> createState() => _QuizPageContentState();
}

class _QuizPageContentState extends State<_QuizPageContent> {
  final List<Map<String, String>> answers = [];
  String? selectedQuizId;

  @override
  void initState() {
    super.initState();
    if (widget.quizzes.isNotEmpty) {
      selectedQuizId = widget.quizzes.first.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<QuizByIdCubit>().getQuizById(quizId: selectedQuizId!);
      });
    }
  }

  void _onAnswerSelected(Map<String, String> answer) {
    final existingAnswerIndex = answers.indexWhere(
      (element) => element["questionId"] == answer["questionId"],
    );

    if (existingAnswerIndex != -1) {
      setState(() {
        answers[existingAnswerIndex]["answerId"] = answer["answerId"]!;
      });
    } else {
      setState(() {
        answers.add(answer);
      });
    }

    print(answers);
  }

  @override
  Widget build(BuildContext context) {
    return widget.quizzes.isEmpty
        ? const EmptyWidget(text: 'There are no quizzes for this lesson')
        : SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 26.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  QuizDropdown(
                    selectedQuizId: selectedQuizId,
                    quizzes: widget.quizzes,
                    onChanged: (value) {
                      setState(() {
                        selectedQuizId = value;
                      });
                      context
                          .read<QuizByIdCubit>()
                          .getQuizById(quizId: value.toString());
                      print("Selected Quiz ID: $selectedQuizId");
                    },
                  ),
                  BlocBuilder<QuizByIdCubit, QuizByIdState>(
                    builder: (context, state) {
                      if (state is QuizByIdSuccessState) {
                        final quizData = state.quizByIdResponse.data;
                        final List<Question> questions =
                            quizData?.questions ?? [];
                        final bool isQuizSubmitted =
                            quizData?.submitted ?? false;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              itemCount: questions.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 18.0.h),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: ColorManager.primary
                                          .withOpacity(0.05),
                                      borderRadius:
                                          BorderRadius.circular(11.57.r),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        right: 32.67.w,
                                        left: 32.67.w,
                                        top: 23.h,
                                        bottom: 60.h,
                                      ),
                                      child: Column(
                                        children: [
                                          QuestionWidget(
                                            index: index,
                                            questions: questions,
                                          ),
                                          DefaultSizedBox.vertical(15.h),
                                          AnswersListWidget(
                                            onAnswerSelected: _onAnswerSelected,
                                            answers: answers,
                                            index: index,
                                            questions: questions,
                                            isQuizSubmitted: isQuizSubmitted,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            state.quizByIdResponse.data?.submitted ?? false
                                ? const SizedBox.shrink()
                                : BlocBuilder<SubmitQuizCubit, SubmitQuizState>(
                                    builder: (context, state) {
                                      return SubmitButton(
                                        buttonContent: state
                                                is SubmitQuizLoadingState
                                            ? SizedBox(
                                                width: 24.w,
                                                height: 24.w,
                                                child:
                                                    const CircularProgressIndicator(
                                                  color: Colors.white,
                                                  strokeWidth: 3,
                                                ),
                                              )
                                            : Text(
                                                AppStrings.submit,
                                                style: getBoldStyle(
                                                    color: ColorManager.white,
                                                    fontSize: 17.13.sp),
                                              ),
                                        onPressed:
                                            state is SubmitQuizLoadingState
                                                ? null
                                                : () {
                                                    context
                                                        .read<SubmitQuizCubit>()
                                                        .submitQuiz(
                                                            quizId:
                                                                selectedQuizId ??
                                                                    '',
                                                            answers: answers);
                                                  },
                                      );
                                    },
                                  ),
                            BlocConsumer<SubmitQuizCubit, SubmitQuizState>(
                              builder: (context, state) {
                                if (state is SubmitQuizErrorState) {
                                  return ErrorText(text: state.failure.error);
                                }
                                return Container();
                              },
                              listener: (context, state) {
                                if (state is SubmitQuizSuccessState) {
                                  context.read<QuizByIdCubit>().getQuizById(
                                      quizId: selectedQuizId ?? '');
                                }
                              },
                            )
                          ],
                        );
                      } else if (state is QuizByIdLoadingState) {
                        return const DefaultLoadingWidget();
                      } else if (state is QuizByIdErrorState) {
                        return Center(
                          child: ErrorText(text: state.failure.error),
                        );
                      }
                      return Container();
                    },
                  ),
                  DefaultSizedBox.vertical(55.h),
                ],
              ),
            ),
          );
  }
}
