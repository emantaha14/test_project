import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';
import '../../../../../core/common_widgets/default_sized_box.dart';
import '../../../data/models/quiz_by_id_model.dart';

class AnswersListWidget extends StatelessWidget {
  final List<Map<String, String>> answers;
  final int index;
  final List<Question> questions;
  final Function(Map<String, String>) onAnswerSelected;
  final bool isQuizSubmitted;

  const AnswersListWidget({
    super.key,
    required this.answers,
    required this.index,
    required this.questions,
    required this.onAnswerSelected,
    required this.isQuizSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final question = questions[index];
    final selectedAnswer = _getSelectedAnswer(question.id ?? '');
    final characters = ["A", "B", "C", "D", "E", "F"];

    return ListView.builder(
      itemCount: question.options?.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, optionIndex) {
        final option = question.options?[optionIndex];
        final isSelected = selectedAnswer == option?.id;
        final isCorrect = option?.isCorrect ?? false;
        final isUserSelection = option?.isUserSelection ?? false;

        Color containerColor = ColorManager.black.withOpacity(0.04);
        Color textColor = ColorManager.black;
        BoxBorder? border;

        if (isQuizSubmitted) {
          if (isUserSelection) {
            containerColor =
                isCorrect ? ColorManager.green : ColorManager.error;
            textColor = Colors.white;
          } else if (isCorrect) {
            border = Border.all(color: ColorManager.green, width: 2);
          }
        } else {
          containerColor = isSelected
              ? ColorManager.darkPrimary
              : ColorManager.black.withOpacity(0.04);
          textColor = isSelected ? ColorManager.white : ColorManager.black;
        }

        return Padding(
          padding: EdgeInsets.only(
              bottom: optionIndex == question.options!.length - 1 ? 0 : 19.h),
          child: InkWell(
            onTap: () {
              if (!isQuizSubmitted) {
                onAnswerSelected({
                  "questionId": question.id ?? '',
                  "answerId": option?.id ?? '',
                });
              }
            },
            child: Container(
              height: 48.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: containerColor,
                borderRadius: BorderRadius.circular(6.13.r),
                border: border,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      '${optionIndex < characters.length ? characters[optionIndex] : String.fromCharCode(65 + optionIndex)}- ',
                      style: getBoldStyle(
                        color: textColor,
                        fontSize: 16.sp,
                      ),
                    ),
                    DefaultSizedBox.horizontal(20.w),
                    Text(
                      option?.title ?? '',
                      style: getRegularStyle(
                        color: textColor,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String? _getSelectedAnswer(String questionId) {
    final answer = answers.firstWhere(
      (element) => element["questionId"] == questionId,
      orElse: () => {},
    );
    return answer["answerId"];
  }
}
