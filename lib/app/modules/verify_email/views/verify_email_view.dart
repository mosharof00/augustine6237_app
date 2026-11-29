import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/extensions/sizedbox_extension.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:augustine6237/app/global/widgets/global_button.dart';
import 'package:augustine6237/app/global/widgets/global_loading.dart';
import 'package:augustine6237/app/core/constants/otp_constants.dart';
import 'package:augustine6237/app/global/widgets/otp_expiry_text.dart';
import 'package:augustine6237/app/global/widgets/otp_pin_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/verify_email_controller.dart';

class VerifyEmailView extends GetView<VerifyEmailController> {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Stack(
        children: [
          Positioned(
            top: -80.h,
            left: -40.w,
            child: Container(
              width: 220.w,
              height: 220.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.brand.withValues(alpha: 0.22),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 18.sp,
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ),
                  12.height,
                  AppText(
                    'Verify your email',
                    style: context.titleLarge.copyWith(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.w800,
                      fontSize: 28.sp,
                    ),
                  ),
                  8.height,
                  AppText(
                    controller.email.isEmpty
                        ? 'Enter the 6-digit code sent to your email.'
                        : 'Enter the 6-digit code sent to ${controller.email}',
                    style: context.bodyMedium.copyWith(
                      color: AppColor.textSecondary,
                      height: 1.4,
                    ),
                  ),
                  8.height,
                  AppText(
                    'OTP is valid for ${OtpConstants.expiryMinutes} minutes.',
                    style: context.bodySmall.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  24.height,
                  OtpPinField(
                    controller: controller.otpController,
                    onCompleted: controller.onVerify,
                  ),
                  14.height,
                  OtpExpiryText(remainingSeconds: controller.remainingSeconds),
                  24.height,
                  Obx(
                    () => GlobalButton(
                      text: 'Verify',
                      height: 52.h,
                      borderRadius: BorderRadius.circular(999),
                      gradient: AppColor.brandGradient,
                      onTap: controller.onVerify,
                      widget: controller.isLoading.value
                          ? GlobalLoading(size: 24.sp, color: AppColor.white)
                          : null,
                    ),
                  ),
                  18.height,
                  Obx(
                    () => GestureDetector(
                      onTap: controller.isResending.value
                          ? null
                          : controller.onResend,
                      child: AppText(
                        controller.isResending.value
                            ? 'Sending…'
                            : "Didn't get a code? Resend",
                        textAlign: TextAlign.center,
                        style: context.bodyMedium.copyWith(
                          color: AppColor.brandAmber,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
