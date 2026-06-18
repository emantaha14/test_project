import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/constants/values_manager.dart';
import 'package:pop_course/config/theme/font_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';

import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';

class DefaultDropDownButton extends StatelessWidget {
  final String? selectedValue;
  final List<DropdownMenuItem<String>> items;
  final Function(String?) onChanged;
  final String menuText;
  final Widget? icon;
  final double? width;
  final double? padding;
  final double? borderRadius;
  final TextStyle? listTextStyle;

  final double? height;
  final TextStyle? menuTextStyle;

  const DefaultDropDownButton(
      {super.key,
      required this.selectedValue,
      required this.items,
      required this.onChanged,
      required this.menuText,
      this.icon,
      this.padding,
      this.height,
      this.borderRadius,
      this.menuTextStyle,
      this.listTextStyle,
      this.width});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding ?? 34.w),
      child: Center(
        child: Container(
          width: width ?? 361.w,
          height: height ?? 60.h,
          decoration: BoxDecoration(
            border: Border.all(
              color: ColorManager.darGrey,
              width: 2.0, // Border width
            ),
            borderRadius: BorderRadius.circular(borderRadius ?? 17.r),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              style: listTextStyle,
              iconStyleData:
                  IconStyleData(icon: SvgPicture.asset(ImageAssets.menuArrow)),
              isExpanded: true,
              hint: Row(
                children: [
                  icon ?? const SizedBox.shrink(),
                  DefaultSizedBox.horizontal(8.w),
                  Expanded(
                    child: Text(
                      menuText,
                      style: menuTextStyle ??
                          getRegularStyle(
                            fontSize: FontSizeManager.s15,
                            color: ColorManager.lightGrey,
                          ),
                    ),
                  ),
                ],
              ),
              items: items,
              value: selectedValue,
              onChanged: onChanged,
              buttonStyleData: ButtonStyleData(
                padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
                height: 40.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.transparent,
                  ),
                ),
              ),
              menuItemStyleData: MenuItemStyleData(
                height: 40.h,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
