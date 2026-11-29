import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/extensions/sizedbox_extension.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/services/local_store_service.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/global/widgets/app_input_text_form_field.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:augustine6237/app/global/widgets/custom_check_box.dart';
import 'package:augustine6237/app/global/widgets/global_button.dart';
import 'package:augustine6237/app/global/widgets/global_loading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Stack(
        children: [
          Positioned(
            top: -100.h,
            right: -40.w,
            child: Container(
              width: 240.w,
              height: 240.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.brand.withValues(alpha: 0.22),
              ),
            ),
          ),
          Positioned(
            bottom: 80.h,
            left: -60.w,
            child: Container(
              width: 200.w,
              height: 200.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.brandAmber.withValues(alpha: 0.12),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 20.h),
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () async {
                          // Only reopen onboarding if the user never finished it.
                          final seen = await HiveService.getOnBoardShowed();
                          if (!seen) {
                            Get.offAllNamed(Routes.ONBOARDING);
                          }
                        },
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 18.sp,
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ),
                    28.height,
                    _AuthBrandMark(),
                    28.height,
                    AppText(
                      'Welcome back',
                      style: context.titleLarge.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 30.sp,
                      ),
                    ),
                    8.height,
                    AppText(
                      'Sign in to Meggram — peer-to-peer predictions with social signal.',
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
                    16.height,
                    PasswordInputField(
                      hintText: 'Enter your password',
                      controller: controller.passwordController,
                      validator: controller.validatePassword,
                    ),
                    12.height,
                    Row(
                      children: [
                        Obx(
                          () => CustomCheckBox(
                            isChecked: controller.rememberMe.value,
                            onTap: controller.toggleRememberMe,
                          ),
                        ),
                        6.width,
                        Expanded(
                          child: GestureDetector(
                            onTap: controller.toggleRememberMe,
                            child: AppText(
                              'Remember this device',
                              style: context.bodyMedium.copyWith(
                                color: AppColor.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.toNamed(Routes.FORGOT_PASSWORD),
                          child: AppText(
                            'Forgot password?',
                            style: context.bodyMedium.copyWith(
                              color: AppColor.brandAmber,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Obx(() {
                      if (!controller.needsVerification.value) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: EdgeInsets.only(top: 14.h),
                        child: GestureDetector(
                          onTap: controller.goToVerifyEmail,
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 12.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.brand.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(14.r),
                              border: Border.all(
                                color: AppColor.brand.withValues(alpha: 0.35),
                              ),
                            ),
                            child: AppText(
                              'Email not verified — tap to enter OTP',
                              textAlign: TextAlign.center,
                              style: context.bodyMedium.copyWith(
                                color: AppColor.brandAmber,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                    28.height,
                    Obx(
                      () => GlobalButton(
                        text: 'Sign in',
                        height: 52.h,
                        borderRadius: BorderRadius.circular(999),
                        gradient: AppColor.brandGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.brand.withValues(alpha: 0.35),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                        ],
                        onTap: controller.onLogin,
                        widget: controller.isLoading.value
                            ? GlobalLoading(size: 24.sp, color: AppColor.white)
                            : null,
                      ),
                    ),
                    22.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText(
                          "Don't have an account? ",
                          style: context.bodyMedium.copyWith(
                            color: AppColor.textSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.offAllNamed(Routes.REGISTER),
                          child: AppText(
                            'Create one',
                            style: context.bodyMedium.copyWith(
                              color: AppColor.brandAmber,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthBrandMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44.w,
          height: 44.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            gradient: AppColor.brandGradient,
            boxShadow: [
              BoxShadow(
                color: AppColor.brand.withValues(alpha: 0.4),
                blurRadius: 18,
              ),
            ],
          ),
          child: AppText(
            'M',
            style: context.titleMedium.copyWith(
              color: AppColor.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        10.width,
        AppText(
          'Meggram',
          style: context.titleMedium.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
