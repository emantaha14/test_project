import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/cart_section/data/models/cart_model.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';

class CourseItemContainer extends StatelessWidget {
  final Item item;
  final void Function() onTap;

  const CourseItemContainer(
      {super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(left: 30.w, bottom: 22.h, right: 23.w, top: 27.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 100.w,
            height: 108.33.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(19.44.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(19.44.r),
              child: Image.network(
                item.imageUrl??"",
                fit: BoxFit.cover,
              ),
            ),
          ),
          DefaultSizedBox.horizontal(15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title??"",
                  style: getSemiBoldStyle(
                    color: ColorManager.black,
                    fontSize: 16.67.sp,
                  ),
                  overflow: TextOverflow.visible,
                ),
                DefaultSizedBox.vertical(17.h),
                Row(
                  children: [
                    Text(
                      item.type??"",
                      style: getSemiBoldStyle(
                          color: ColorManager.black.withOpacity(0.42),
                          fontSize: 15.74.sp),
                    ),
                    DefaultSizedBox.horizontal(7.w),
                    Text(
                      '\$${item.price}',
                      style: getBoldStyle(
                          color: ColorManager.primary, fontSize: 15.74.sp),
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: onTap,
                      child: CircleAvatar(
                        backgroundColor: ColorManager.black.withOpacity(0.09),
                        child: Image.asset(ImageAssets.trashIcon),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
