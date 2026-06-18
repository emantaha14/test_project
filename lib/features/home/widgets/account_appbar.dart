import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';

import '../../../config/theme/color_manager.dart';

class AccountAppbar extends StatelessWidget {
  final String title;

  const AccountAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 30.w, top: 30.h, bottom: 39),
      child: Row(
        children: [
          IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              color: ColorManager.primary,
              onPressed: () {
                Navigator.maybePop(context);
              }),
          DefaultSizedBox.horizontal(8.w),
          Text(
            title,
            style: getSemiBoldStyle(
                color: ColorManager.primary, fontSize: 21.58.sp),
          ),
        ],
      ),
    );
  }
}
