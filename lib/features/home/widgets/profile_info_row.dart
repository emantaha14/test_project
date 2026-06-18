import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/core/helper/constants.dart';
import 'package:pop_course/features/splash/domain/entities/user_info_entitiy.dart';

import '../../../config/constants/assets_manager.dart';
import '../../../config/theme/color_manager.dart';

class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(ImageAssets.profileImage),
        DefaultSizedBox.horizontal(17.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(UserInformation().fullName?.trim()??'', style: getSemiBoldStyle(color: ColorManager.black, fontSize: 21.89.sp),),
            Text(UserInformation().email?.trim()??'', style: getRegularStyle(color: ColorManager.black.withOpacity(0.49), fontSize: 15.99.sp),)
          ],
        )
      ],
    );
  }
}
