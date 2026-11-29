import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/extensions/text_style_extension.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/global/widgets/app_text.dart';
import 'package:get/get.dart';

class OtpExpiryText extends StatelessWidget {
  const OtpExpiryText({
    super.key,
    required this.remainingSeconds,
  });

  final RxInt remainingSeconds;

  static String format(int totalSeconds) {
    final safe = totalSeconds < 0 ? 0 : totalSeconds;
    final minutes = safe ~/ 60;
    final seconds = safe % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final remaining = remainingSeconds.value;
      final expired = remaining <= 0;
      return AppText(
        expired
            ? 'Code expired — request a new one.'
            : 'Code expires in ${format(remaining)}',
        textAlign: TextAlign.center,
        style: context.bodyMedium.copyWith(
          color: expired ? AppColor.error : AppColor.textSecondary,
          fontWeight: FontWeight.w500,
        ),
      );
    });
  }
}
