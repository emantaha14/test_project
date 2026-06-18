import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../config/theme/color_manager.dart';

class DefaultTextField extends StatelessWidget {
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;

  final FocusNode focusNode;
  final IconData? prefixIcon;
  final String hintText;
  final bool isButtonPressed;
  final String? Function(String?)? validator;
  final bool? isPasswordVisible;
  final VoidCallback? onToggleVisibility;
  final bool isPassword;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;

  const DefaultTextField({
    super.key,
    required this.controller,
    required this.formKey,
    required this.focusNode,
    required this.prefixIcon,
    required this.hintText,
    required this.isButtonPressed,
    required this.validator,
    this.isPasswordVisible,
    this.onToggleVisibility,
    required this.isPassword,
    this.keyboardType,
    this.onChanged,
  });

  Color _getPrefixIconColor() {
    if (isButtonPressed && formKey.currentState?.validate() == false) {
      return ColorManager.error;
    } else if (focusNode.hasFocus) {
      return ColorManager.primary;
    } else {
      return ColorManager.lightGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: TextFormField(
          textInputAction: TextInputAction.next,
          keyboardType: keyboardType,
          obscureText: isPassword ? isPasswordVisible ?? true : false,
          focusNode: focusNode,
          controller: controller,
          style: TextStyle(color: ColorManager.primary, fontSize: 15),
          // Adjust text style as needed
          decoration: InputDecoration(
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: InkWell(
                onTap: onToggleVisibility,
                child: isPassword
                    ? Icon(
                        isPasswordVisible ?? false
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.grey,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
            hintText: hintText,
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Icon(prefixIcon, color: _getPrefixIconColor()),
            ),
          ),
          validator: validator,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
