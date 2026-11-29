import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/extensions/sizedbox_extension.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/global/widgets/app_input_text_form_field.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:augustine6237/app/global/widgets/global_button.dart';
import 'package:augustine6237/app/global/widgets/global_loading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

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
                12.height,
                AppText(
                  'Reset your password',
                  style: context.titleLarge.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w800,
                    fontSize: 28.sp,
                  ),
                ),
                8.height,
                AppText(
                  "We'll email a 6-digit code so you can set a new password. The code expires in 10 minutes.",
                  style: context.bodyMedium.copyWith(
                    color: AppColor.textSecondary,
                    height: 1.4,
                  ),
                ),
                28.height,
                AppInputTextFormField(
                  label: 'Email',
                  hintText: 'you@example.com',
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: controller.validateEmail,
                ),
                28.height,
                Obx(
                  () => GlobalButton(
                    text: 'Send code',
                    height: 52.h,
                    borderRadius: BorderRadius.circular(999),
                    gradient: AppColor.brandGradient,
                    onTap: controller.onSubmit,
                    widget: controller.isLoading.value
                        ? GlobalLoading(size: 24.sp, color: AppColor.white)
                        : null,
                  ),
                ),
                18.height,
                GestureDetector(
                  onTap: () => Get.offNamed(Routes.LOGIN),
                  child: AppText(
                    'Back to sign in',
                    textAlign: TextAlign.center,
                    style: context.bodyMedium.copyWith(
                      color: AppColor.brandAmber,
                      fontWeight: FontWeight.w600,
                    ),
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
