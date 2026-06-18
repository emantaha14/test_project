import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/lesson_by_id/presentation/cubit/mark_as_finished/mark_finished_cubit.dart';

import '../../../../../config/theme/color_manager.dart';
import '../../../../../config/theme/styles_manager.dart';
import '../../../../../core/common_widgets/default_sized_box.dart';

class MarkAsFinishedButton extends StatelessWidget {
  final String lessonId;

  const MarkAsFinishedButton({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MarkFinishedCubit, MarkFinishedState>(
      listener: (context, state) {
        if (state is MarkFinishedErrorState && state.lessonId == lessonId) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.failure.toString())),
          );
        }
      },
      builder: (context, state) {
        final isLoading =
            state is MarkFinishedLoadingState && state.lessonId == lessonId;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: SizedBox(
            height: 53.h,
            child: ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () {
                      context.read<MarkFinishedCubit>().markLessonFinished(
                            lessonId: lessonId,
                          );
                    },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(ColorManager.darkGreen),
              ),
              child: isLoading
                  ? SizedBox(
                      width: 24.w,
                      height: 24.w,
                      child: const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline,
                            color: ColorManager.white),
                        DefaultSizedBox.horizontal(11.w),
                        Text(
                          'Mark as finished',
                          style: getMediumStyle(
                              color: ColorManager.white, fontSize: 16.sp),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}
