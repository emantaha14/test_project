import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../config/theme/styles_manager.dart';
import '../../../../core/common_widgets/default_sized_box.dart';

class CourseChaptersAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String? image;
  final void Function()? onPressed;

  const CourseChaptersAppBar(
      {super.key, required this.title, this.image, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      backgroundColor: ColorManager.white,
      elevation: 0.5,
      leading: IconButton(
        onPressed: onPressed ??
            () {
              Navigator.maybePop(context);
            },
        icon: const Icon(Icons.arrow_back_ios_new_sharp),
      ),
      title: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.network(
              image ??
                  "https://images.pexels.com/photos/326055/pexels-photo-326055.jpeg",
              width: 43.w,
              height: 34.h,
              fit: BoxFit.cover,
            ),
          ),
          DefaultSizedBox.horizontal(17.w),
          Text(
            title,
            style: getMediumStyle(color: ColorManager.black, fontSize: 20.sp),
          )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(75.h);
}
