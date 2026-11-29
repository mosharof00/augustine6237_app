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
import '../controllers/register_controller.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Stack(
        children: [
          Positioned(
            top: -80.h,
            left: -50.w,
            child: Container(
              width: 220.w,
              height: 220.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.brand.withValues(alpha: 0.22),
              ),
            ),
          ),
          Positioned(
            bottom: 40.h,
            right: -40.w,
            child: Container(
              width: 200.w,
              height: 200.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.brandAmber.withValues(alpha: 0.14),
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
                    _BrandMark(),
                    24.height,
                    AppText(
                      'Create your account',
                      style: context.titleLarge.copyWith(
                        color: AppColor.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 28.sp,
                      ),
                    ),
                    8.height,
                    AppText(
                      'Join Meggram — bet on real-world outcomes with friends and sharp bettors.',
                      style: context.bodyMedium.copyWith(
                        color: AppColor.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    24.height,
                    AppInputTextFormField(
                      label: 'Name',
                      hintText: 'Alex Rivera',
                      controller: controller.nameController,
                      validator: controller.validateName,
                    ),
                    14.height,
                    AppInputTextFormField(
                      label: 'Email',
                      hintText: 'you@example.com',
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: controller.validateEmail,
                    ),
                    14.height,
                    AppInputTextFormField(
                      label: 'Phone (optional)',
                      hintText: 'Phone number',
                      controller: controller.phoneController,
                      keyboardType: TextInputType.phone,
                      validator: controller.validatePhone,
                    ),
                    14.height,
                    PasswordInputField(
                      label: 'Password',
                      hintText: 'At least 8 characters',
                      controller: controller.passwordController,
                      validator: controller.validatePassword,
                    ),
                    14.height,
                    PasswordInputField(
                      label: 'Confirm password',
                      hintText: 'Re-enter your password',
                      controller: controller.confirmPasswordController,
                      validator: controller.validateConfirmPassword,
                    ),
                    24.height,
                    Obx(
                      () => GlobalButton(
                        text: 'Create account',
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
                        onTap: controller.onRegister,
                        widget: controller.isLoading.value
                            ? GlobalLoading(size: 24.sp, color: AppColor.white)
                            : null,
                      ),
                    ),
                    18.height,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText(
                          'Already have an account? ',
                          style: context.bodyMedium.copyWith(
                            color: AppColor.textSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.offNamed(Routes.LOGIN),
                          child: AppText(
                            'Log in',
                            style: context.bodyMedium.copyWith(
                              color: AppColor.brandAmber,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    16.height,
                    AppText(
                      "By continuing you confirm you're 18+ and agree to the Terms and Privacy Policy.",
                      style: context.bodySmall.copyWith(
                        color: AppColor.textDim,
                        height: 1.35,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    12.height,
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

class _BrandMark extends StatelessWidget {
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
