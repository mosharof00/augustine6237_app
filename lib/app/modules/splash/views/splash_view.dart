import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_color.dart';
import '../../../global/widgets/app_text.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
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
                color: AppColor.brand.withValues(alpha: 0.25),
              ),
            ),
          ),
          Positioned(
            bottom: -40.h,
            right: -30.w,
            child: Container(
              width: 200.w,
              height: 200.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.brandAmber.withValues(alpha: 0.15),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88.w,
                  height: 88.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28.r),
                    gradient: AppColor.brandGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.brand.withValues(alpha: 0.45),
                        blurRadius: 32,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Text(
                    'M',
                    style: TextStyle(
                      color: AppColor.white,
                      fontSize: 40.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(duration: 700.ms)
                    .scale(begin: const Offset(0.85, 0.85), end: const Offset(1, 1)),
                SizedBox(height: 18.h),
                AppText(
                  'Meggram',
                  style: TextStyle(
                    color: AppColor.textPrimary,
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ).animate().fadeIn(delay: 200.ms, duration: 600.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
