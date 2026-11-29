import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/extensions/sizedbox_extension.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/global/widgets/app_input_text_form_field.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:augustine6237/app/global/widgets/global_button.dart';
import 'package:augustine6237/app/global/widgets/global_loading.dart';
import 'package:augustine6237/app/core/constants/otp_constants.dart';
import 'package:augustine6237/app/global/widgets/otp_expiry_text.dart';
import 'package:augustine6237/app/global/widgets/otp_pin_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 20.h),
          child: Form(
            key: controller.formKey,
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
                8.height,
                AppText(
                  'Set a new password',
                  style: context.titleLarge.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: 28.sp,
                  ),
                ),
                8.height,
                AppText(
                  'Enter the OTP from your email, then choose a new password. Valid for ${OtpConstants.expiryMinutes} minutes.',
                  style: context.bodyMedium.copyWith(
                    color: AppColor.textSecondary,
                    height: 1.4,
                  ),
                ),
                24.height,
                AppInputTextFormField(
                  label: 'Email',
                  hintText: 'you@example.com',
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: controller.validateEmail,
                ),
                16.height,
                AppText(
                  'OTP code',
                  style: context.titleSmall.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                8.height,
                OtpPinField(
                  controller: controller.otpController,
                  validator: controller.validateOtp,
                ),
                12.height,
                OtpExpiryText(remainingSeconds: controller.remainingSeconds),
                16.height,
                PasswordInputField(
                  label: 'New password',
                  hintText: 'At least 6 characters',
                  controller: controller.passwordController,
                  validator: controller.validatePassword,
                ),
                14.height,
                PasswordInputField(
                  label: 'Confirm password',
                  hintText: 'Re-enter password',
                  controller: controller.confirmController,
                  validator: controller.validateConfirm,
                ),
                28.height,
                Obx(
                  () => GlobalButton(
                    text: 'Update password',
                    height: 52.h,
                    borderRadius: BorderRadius.circular(999),
                    gradient: AppColor.brandGradient,
                    onTap: controller.onSubmit,
                    widget: controller.isLoading.value
                        ? GlobalLoading(size: 24.sp, color: AppColor.white)
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
