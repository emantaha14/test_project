import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pop_course/config/constants/assets_manager.dart';
import 'package:pop_course/config/theme/color_manager.dart';
import 'package:pop_course/config/theme/styles_manager.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/lesson_by_id/presentation/widgets/empty_widget.dart';
import '../../data/models/lesson_by_id_model.dart';
import '../widgets/attachments_widgets/download_button.dart';

class AttachmentsPage extends StatelessWidget {
  final List<Attachment> attachments;

  const AttachmentsPage({super.key, required this.attachments});

  Future downloadFile({required String url}) async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.storage,
    ].request();

    if (statuses[Permission.storage]!.isGranted) {
      String path = await FilePicker.platform.getDirectoryPath() ?? '';
      if (path.isNotEmpty) {
        String fileName = url.split('/').last;
        String savePath = '$path/$fileName';
        print(savePath);
        try {
          await Dio().download(
            url,
            savePath,
            onReceiveProgress: (received, total) {
              if (total != -1) {
                print('${(received / total * 100).toStringAsFixed(0)}%');
              }
            },
          );
          Fluttertoast.showToast(
            msg: "File successfully downloaded!",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: ColorManager.green,
            timeInSecForIosWeb: 1,
          );
          print('File is saved to download folde.');
        } on DioError catch (e) {
          print(e.message.toString());
        }
      } else {
        print('No permission to read and write.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return attachments.isEmpty
        ? const EmptyWidget(
            text: 'There are no attachments for this lesson',
          )
        : Column(
            children: [
              DefaultSizedBox.vertical(33.h),
              ListView.builder(
                itemCount: attachments.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return SizedBox(
                    height: 180.h,
                    width: double.infinity,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 41.w),
                          child: Row(
                            children: [
                              SvgPicture.string(ImageAssets.fileImage),
                              DefaultSizedBox.horizontal(14.w),
                              Flexible(
                                child: Text(
                                  maxLines: 2,
                                  attachments[index].title,
                                  style: getRegularStyle(
                                          color: ColorManager.black,
                                          fontSize: 17.sp)
                                      .copyWith(
                                          overflow: TextOverflow.ellipsis,
                                          height: 1.8.h),
                                ),
                              )
                            ],
                          ),
                        ),
                        DefaultSizedBox.vertical(16.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 35.w),
                          child: DownloadButton(
                            onPressed: () async {
                              await downloadFile(url: attachments[index].url);
                            },
                          ),
                        ),
                        DefaultSizedBox.vertical(29.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 27.w),
                          child: Divider(
                            color: ColorManager.black.withOpacity(0.13),
                          ),
                        )
                      ],
                    ),
                  );
                },
              )
            ],
          );
  }
}
