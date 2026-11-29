import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/extensions/sizedbox_extension.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShellPlaceholderView extends StatelessWidget {
  const ShellPlaceholderView({
    super.key,
    required this.title,
    required this.body,
    this.icon = Icons.auto_awesome,
  });

  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.background,
        elevation: 0,
        title: AppText(
          title,
          style: context.titleMedium.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72.w,
                height: 72.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColor.brandGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.brand.withValues(alpha: 0.35),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(icon, color: AppColor.white, size: 32.sp),
              ),
              20.height,
              AppText(
                title,
                textAlign: TextAlign.center,
                style: context.titleMedium.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              8.height,
              AppText(
                body,
                textAlign: TextAlign.center,
                style: context.bodyMedium.copyWith(
                  color: AppColor.textSecondary,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
