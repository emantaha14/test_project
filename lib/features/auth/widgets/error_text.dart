import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';

class ErrorText extends StatelessWidget {
  const ErrorText({super.key, required this.text, this.align});

  final String text;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: align ?? TextAlign.start,
      text,
      style: getRegularStyle(color: ColorManager.error, fontSize: 15.sp),
    );
  }
}
