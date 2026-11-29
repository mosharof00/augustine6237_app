import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

/// Meggram OTP field — wraps Pinput in a real Material sheet so ink/focus work
/// under GetX routes (LookupBoundary-safe with pinput 5.x + Flutter Material).
class OtpPinField extends StatelessWidget {
  const OtpPinField({
    super.key,
    required this.controller,
    this.length = 6,
    this.onCompleted,
    this.validator,
  });

  final TextEditingController controller;
  final int length;
  final ValueChanged<String>? onCompleted;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final pinTheme = PinTheme(
      width: 46.w,
      height: 52.h,
      textStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        color: AppColor.textPrimary,
      ),
      decoration: BoxDecoration(
        color: AppColor.surfaceSubtle,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColor.borderSubtle),
      ),
    );

    return Material(
      color: Colors.transparent,
      child: Pinput(
        length: length,
        controller: controller,
        defaultPinTheme: pinTheme,
        focusedPinTheme: pinTheme.copyWith(
          decoration: pinTheme.decoration!.copyWith(
            border: Border.all(color: AppColor.brand, width: 1.4),
          ),
        ),
        submittedPinTheme: pinTheme.copyWith(
          decoration: pinTheme.decoration!.copyWith(
            border: Border.all(color: AppColor.brandAmber),
          ),
        ),
        onCompleted: onCompleted,
        validator: validator,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }
}
