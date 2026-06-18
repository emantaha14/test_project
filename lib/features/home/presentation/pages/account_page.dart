import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/home/presentation/pages/edit_profile_page.dart';
import 'package:pop_course/features/home/presentation/pages/orders_page.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../../../../core/helper/global_methods.dart';
import '../../widgets/acc_info_container.dart';
import '../../widgets/profile_info_row.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(right: 27.w, left: 27.w, top: 60.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileInfoRow(),
              DefaultSizedBox.vertical(35.h),
              Text(
                AppStrings.accInfo,
                style: getBoldStyle(
                    color: ColorManager.black.withOpacity(0.65),
                    fontSize: 16.sp),
              ),
              DefaultSizedBox.vertical(17.h),
              Column(
                children: [
                  AccInfoContainer(
                    onTab: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfilePage(),
                          ));
                    },
                    border: 0,
                    icon: SvgPicture.asset(ImageAssets.editIcon),
                    title: AppStrings.editProfile,
                  ),
                  DefaultSizedBox.vertical(5.h),
                  AccInfoContainer(
                    onTab: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const OrdersPage(),
                          ));
                    },
                    border: 1,
                    icon: SvgPicture.asset(ImageAssets.orderIcon),
                    title: AppStrings.yourOrders,
                  ),
                  DefaultSizedBox.vertical(5.h),
                  AccInfoContainer(
                    border: 2,
                    icon: SvgPicture.asset(ImageAssets.logoutIcon),
                    title: AppStrings.logout,
                    color: ColorManager.error,
                    onTab: () {
                      showDialogFun(context,
                          subtitle: AppStrings.dialogSubtitle,
                          title: AppStrings.confirmLogout);
                    },
                  ),
                ],
              ),
              DefaultSizedBox.vertical(31.h),
              Text(
                AppStrings.application,
                style: getBoldStyle(
                    color: ColorManager.black.withOpacity(0.65),
                    fontSize: 16.sp),
              ),
              DefaultSizedBox.vertical(17.h),
              Column(
                children: [
                  AccInfoContainer(
                    border: 0,
                    icon: SvgPicture.asset(ImageAssets.whatsappIcon),
                    title: AppStrings.techSupport,
                  ),
                  DefaultSizedBox.vertical(5.h),
                  AccInfoContainer(
                    border: 2,
                    icon: SvgPicture.asset(ImageAssets.policyIcon),
                    title: AppStrings.privacyPolicy,
                  ),
                  DefaultSizedBox.vertical(5.h),
                  AccInfoContainer(
                    border: 1,
                    icon: SvgPicture.asset(ImageAssets.aboutAppIcon),
                    title: AppStrings.aboutApp,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
