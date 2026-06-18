import 'package:flutter/material.dart';
import 'package:pop_course/config/theme/color_manager.dart';

class DefaultLoadingWidget extends StatelessWidget {
  final Color? color;

  const DefaultLoadingWidget({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).size.height / 3.9),
        child: CircularProgressIndicator(
          color: color ?? ColorManager.primary,
        ),
      ),
    );
  }
}
