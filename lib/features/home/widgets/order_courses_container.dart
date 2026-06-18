import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/features/buy_course_section/presentation/pages/course_buy_page.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';
import '../data/models/my_orders_model.dart';

class OrderCoursesContainer extends StatelessWidget {
  final OrderItem orderItem;

  const OrderCoursesContainer(
      {super.key, required this.orderItem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 36.w, left: 36.w, bottom: 28.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 51.5.w,
            height: 49.36.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(9.92.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9.92.r),
              child: Image.network(
                orderItem.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
          DefaultSizedBox.horizontal(11.82.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderItem.title,
                  style: getRegularStyle(
                      color: ColorManager.black, fontSize: 16.sp),
                ),
                DefaultSizedBox.vertical(11.h),
                InkWell(
                  onTap: () {
                    String? courseId = '';
                    if (orderItem.type == 'course') {
                      courseId = orderItem.id;
                    } else {
                      courseId = orderItem.course?.id ?? '';
                    }
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CourseBuyPage(
                            courseId: courseId,
                          ),
                        ));
                  },
                  child: Text(
                    'Tap to view',
                    style: getSemiBoldStyle(
                        color: ColorManager.primary, fontSize: 15.sp),
                  ),
                ),
              ],
            ),
          ),
          DefaultSizedBox.horizontal(42.w),
          SizedBox(
            height: 34.43.h,
            child: VerticalDivider(
              thickness: 3,
              color: ColorManager.black.withOpacity(0.1),
            ),
          ),
          DefaultSizedBox.horizontal(22.w),
          Text(
            '\$${orderItem.price}',
            style: getSemiBoldStyle(
                color: ColorManager.black.withOpacity(0.57),
                fontSize: 17.22.sp),
          ),
        ],
      ),
    );
  }
}
