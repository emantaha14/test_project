import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/lesson_by_id/data/models/quiz_by_id_model.dart';

import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';

class QuestionWidget extends StatelessWidget {
  final List<Question> questions;
  final int index;

  const QuestionWidget(
      {super.key, required this.questions, required this.index});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Q${index+1}) ',
              style: getBoldStyle(color: ColorManager.primary, fontSize: 17.sp),
            ),
            TextSpan(
              text: questions[index].title,
              style: getMediumStyle(color: ColorManager.black, fontSize: 17.sp),
            ),
          ],
        ),
      ),
    );
  }
}
