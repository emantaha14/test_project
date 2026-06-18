import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';
import '../../../config/constants/strings_manager.dart';
import '../../../config/constants/values_manager.dart';
import '../../../config/theme/color_manager.dart';
import '../../../config/theme/styles_manager.dart';

class SendCodeCountdown extends StatefulWidget {
  final Duration initialDuration;
  final VoidCallback onTimerComplete;

  const SendCodeCountdown({
    Key? key,
    required this.initialDuration,
    required this.onTimerComplete,
  }) : super(key: key);

  @override
  _SendCodeCountdownState createState() => _SendCodeCountdownState();
}

class _SendCodeCountdownState extends State<SendCodeCountdown> {
  late Duration _currentDuration;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _currentDuration = widget.initialDuration;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentDuration.inSeconds > 0) {
        setState(() {
          _currentDuration = _currentDuration - const Duration(seconds: 1);
        });
      } else {
        _timer?.cancel();
        widget.onTimerComplete();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedTime = _formatDuration(_currentDuration);

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
              text: AppStrings.sendCodeAgain,
              style: getLightStyle(
                  color: ColorManager.black84, fontSize: 17.sp)),
          TextSpan(
            text: formattedTime,
            style: getRegularStyle(
                color: ColorManager.primary, fontSize: 17.sp),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    return "${twoDigits(duration.inMinutes)}:${twoDigits(duration.inSeconds.remainder(60))}";
  }
}
