import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:pop_course/features/home/data/models/my_orders_model.dart';
import '../../../config/constants/assets_manager.dart';
import '../../../config/constants/strings_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';
import '../../../core/common_widgets/default_sized_box.dart';
import 'order_courses_container.dart';

class OrderIdContainer extends StatefulWidget {
  final OrderData orderData;

  const OrderIdContainer({super.key, required this.orderData});

  @override
  OrderIdContainerState createState() => OrderIdContainerState();
}

class OrderIdContainerState extends State<OrderIdContainer> {
  bool showCourses = false;

  @override
  Widget build(BuildContext context) {
    DateTime dateTime = DateTime.parse(widget.orderData.createdAt.toString());
    String formattedDate = DateFormat('d-M-yyyy').format(dateTime);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: SizedBox(
            height: 122.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    width: 70.71.w,
                    height: 67.76.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9.92.r),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9.92.r),
                      child: Image.network(
                        widget.orderData.items[0].imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                DefaultSizedBox.horizontal(11.82.w),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Order ID: ${widget.orderData.id}',
                        style: getMediumStyle(
                            color: ColorManager.black, fontSize: 16.sp),
                      ),
                      DefaultSizedBox.vertical(11.h),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: formattedDate,
                              style: getMediumStyle(
                                  color: ColorManager.black.withOpacity(0.65),
                                  fontSize: 15.sp),
                            ),
                            TextSpan(
                              text: ' - \$${widget.orderData.total}',
                              style: getSemiBoldStyle(
                                  color: ColorManager.black, fontSize: 15.sp),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                DefaultSizedBox.horizontal(42.w),
                SizedBox(
                  height: 61.51.h,
                  child: VerticalDivider(
                    thickness: 3,
                    color: ColorManager.black.withOpacity(0.1),
                  ),
                ),
                DefaultSizedBox.horizontal(22.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 97.85.w,
                      height: 35.49.h,
                      decoration: BoxDecoration(
                        color: widget.orderData.status == 'COMPLETED'
                            ? ColorManager.green.withOpacity(0.15)
                            : widget.orderData.status == 'PENDING'
                                ? ColorManager.orderLightGray
                                : ColorManager.lightRed,
                        borderRadius: BorderRadius.circular(9.67.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            backgroundColor:
                                widget.orderData.status == 'COMPLETED'
                                    ? ColorManager.green
                                    : widget.orderData.status == 'PENDING'
                                        ? ColorManager.orderDarkGray
                                        : ColorManager.error,
                            radius: 3,
                          ),
                          DefaultSizedBox.horizontal(5.76.w),
                          Text(
                            widget.orderData.status == 'COMPLETED'
                                ? AppStrings.done
                                : widget.orderData.status == 'PENDING'
                                    ? AppStrings.pending
                                    : AppStrings.cancelled,
                            style: getMediumStyle(
                                color: widget.orderData.status == 'COMPLETED'
                                    ? ColorManager.green
                                    : widget.orderData.status == 'PENDING'
                                        ? ColorManager.orderDarkGray
                                        : ColorManager.error,
                                fontSize: 13.43.sp),
                          ),
                        ],
                      ),
                    ),
                    DefaultSizedBox.vertical(9.h),
                    InkWell(
                      onTap: () {
                        setState(() {
                          showCourses = !showCourses;
                        });
                      },
                      child: Row(
                        children: [
                          Text(
                            '${widget.orderData.items.length} Courses',
                            style: getMediumStyle(
                                color: ColorManager.black.withOpacity(0.53),
                                fontSize: 14.sp),
                          ),
                          Icon(
                            showCourses
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: ColorManager.black.withOpacity(0.64),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (showCourses)
          ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.orderData.items.length,
            itemBuilder: (context, index) {
              return OrderCoursesContainer(
                  orderItem: widget.orderData.items[index]);
            },
          ),
      ],
    );
  }
}
