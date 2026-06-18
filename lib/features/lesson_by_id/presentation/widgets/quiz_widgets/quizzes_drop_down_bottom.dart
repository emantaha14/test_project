import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/core/app/app.dart';
import 'package:pop_course/features/lesson_by_id/data/models/lesson_by_id_model.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/quiz_by_id/quiz_by_id_cubit.dart';

import '../../../../auth/widgets/default_drop_down_button.dart';

class QuizDropdown extends StatefulWidget {
  final List<Quiz> quizzes;
  final Function(String?) onChanged;
  final String? selectedQuizId;

  const QuizDropdown({
    super.key,
    required this.quizzes,
    required this.onChanged,
    required this.selectedQuizId,
  });

  @override
  _QuizDropdownState createState() => _QuizDropdownState();
}

class _QuizDropdownState extends State<QuizDropdown> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: DefaultDropDownButton(
            width: double.infinity,
            padding: 0.w,
            selectedValue: widget.selectedQuizId, // Pass selectedQuizId
            menuText: "Select Quiz",
            icon: const SizedBox.shrink(),
            items: widget.quizzes.map((quiz) {
              return DropdownMenuItem<String>(
                value: quiz.id,
                child: Text(quiz.title ?? ''),
              );
            }).toList(),
            onChanged: widget.onChanged,
          ),
        ),
      ),
    );
  }
}