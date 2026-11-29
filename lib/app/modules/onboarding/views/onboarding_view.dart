import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/extensions/sizedbox_extension.dart';
import '../../../core/extensions/text_style_extension.dart';
import '../../../core/services/local_store_service.dart';
import '../../../core/theme/app_color.dart';
import '../../../global/widgets/app_text.dart';
import '../../../global/widgets/global_button.dart';
import '../../../routes/app_pages.dart';

class _Slide {
  const _Slide({
    required this.title,
    required this.body,
    required this.preview,
  });

  final String title;
  final String body;
  final Widget preview;
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

void _finishOnboarding(String route) {
  HiveService.setOnBoardShowed(true);
  Get.offAllNamed(route);
}

class _OnboardingViewState extends State<OnboardingView> {
  int index = 0;

  List<_Slide> get slides => [
        _Slide(
          title: 'Bet on what actually happens',
          body:
              'Post public bets on sports, politics, and culture. Anyone can take the other side — outcomes settle on evidence.',
          preview: const _PublicBetPreview(),
        ),
        _Slide(
          title: 'Private bets with your people',
          body:
              'Share an invite link. Only people you invite can see and join, and every stake sits safely until settlement.',
          preview: const _PrivateBetPreview(),
        ),
        _Slide(
          title: 'Follow sharp bettors. Research with AI.',
          body:
              'Every win and loss is public. Follow the best, and ask MEG before you put money down.',
          preview: const _SocialAiPreview(),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final slide = slides[index];
    final isLast = index == slides.length - 1;

    return Scaffold(
      backgroundColor: AppColor.background,
      body: Stack(
        children: [
          Positioned(
            top: -80.h,
            left: -60.w,
            child: _Glow(color: AppColor.brand.withValues(alpha: 0.28), size: 220),
          ),
          Positioned(
            bottom: 40.h,
            right: -40.w,
            child: _Glow(color: AppColor.brandAmber.withValues(alpha: 0.18), size: 260),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _BrandRow(),
                  20.height,
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      child: KeyedSubtree(
                        key: ValueKey(index),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return SingleChildScrollView(
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minHeight: constraints.maxHeight,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    SizedBox(
                                      height: constraints.maxHeight * 0.52,
                                      width: constraints.maxWidth,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment: Alignment.center,
                                        child: SizedBox(
                                          width: constraints.maxWidth,
                                          child: slide.preview,
                                        ),
                                      ),
                                    ),
                                    16.height,
                                    AppText(
                                      slide.title,
                                      style: context.titleLarge.copyWith(
                                        color: AppColor.textPrimary,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 26.sp,
                                        height: 1.15,
                                      ),
                                    ),
                                    10.height,
                                    AppText(
                                      slide.body,
                                      style: context.bodyMedium.copyWith(
                                        color: AppColor.textSecondary,
                                        height: 1.45,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  18.height,
                  Row(
                    children: List.generate(slides.length, (i) {
                      final active = i == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.only(right: 6.w),
                        height: 6.h,
                        width: active ? 28.w : 6.w,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColor.brand
                              : AppColor.textDim.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      );
                    }),
                  ),
                  22.height,
                  GlobalButton(
                    text: isLast ? 'Get started' : 'Next',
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
                    onTap: () {
                      if (isLast) {
                        _finishOnboarding(Routes.REGISTER);
                      } else {
                        setState(() => index += 1);
                      }
                    },
                  ),
                  14.height,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => _finishOnboarding(Routes.REGISTER),
                        child: AppText(
                          'Skip',
                          style: context.bodyMedium.copyWith(
                            color: AppColor.textSecondary,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _finishOnboarding(Routes.LOGIN),
                        child: AppText(
                          'I already have an account',
                          style: context.bodyMedium.copyWith(
                            color: AppColor.brandAmber,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _BrandRow extends StatelessWidget {
  const _BrandRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40.w,
          height: 40.w,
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

class _PreviewShell extends StatelessWidget {
  const _PreviewShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: AppColor.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _PublicBetPreview extends StatelessWidget {
  const _PublicBetPreview();

  @override
  Widget build(BuildContext context) {
    return _PreviewShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18.r,
                backgroundColor: AppColor.brand,
                child: const Text('MH', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              10.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText('Marcus Hale', style: context.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    AppText('@sportspro · 78%', style: context.bodySmall.copyWith(color: AppColor.textSecondary)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColor.statusSuccess.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: AppText(
                  'Open',
                  style: context.bodySmall.copyWith(
                    color: AppColor.statusSuccess,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          14.height,
          AppText(
            'Will the Dodgers win the 2026 World Series?',
            style: context.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimary,
            ),
          ),
          12.height,
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: 0.62,
              minHeight: 8.h,
              backgroundColor: AppColor.surfaceSubtle,
              color: AppColor.brand,
            ),
          ),
          12.height,
          AppText(
            'Total pot \$500',
            style: context.titleMedium.copyWith(
              color: AppColor.statusSuccess,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrivateBetPreview extends StatelessWidget {
  const _PrivateBetPreview();

  @override
  Widget build(BuildContext context) {
    return _PreviewShell(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppColor.surfaceSubtle,
              borderRadius: BorderRadius.circular(99),
            ),
            child: AppText(
              'Private · invite only',
              style: context.bodySmall.copyWith(color: AppColor.textSecondary),
            ),
          ),
          14.height,
          AppText(
            'Will Mike run the Philly Marathon under 4 hours?',
            style: context.bodyLarge.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColor.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          16.height,
          Container(
            width: 120.w,
            height: 120.w,
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: Image.asset(
                'assets/images/onboarding_qr_invite.jpg',
                fit: BoxFit.contain,
              ),
            ),
          ),
          12.height,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColor.surfaceSubtle,
              borderRadius: BorderRadius.circular(99),
            ),
            child: AppText(
              'meggram.app/join/philly-sub4',
              style: context.bodySmall.copyWith(color: AppColor.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialAiPreview extends StatelessWidget {
  const _SocialAiPreview();

  @override
  Widget build(BuildContext context) {
    return _PreviewShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColor.surfaceSubtle.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16.r,
                  backgroundColor: AppColor.brand,
                  child: const Text('KW', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
                8.width,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText('@statsnerd', style: context.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      AppText('241 W · 108 L', style: context.bodySmall.copyWith(color: AppColor.textSecondary)),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColor.brand.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: AppText(
                    '69%',
                    style: context.bodySmall.copyWith(
                      color: AppColor.brandAmber,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          12.height,
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              constraints: BoxConstraints(maxWidth: 0.75.sw),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: AppColor.brand.withValues(alpha: 0.9),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(4.r),
                ),
              ),
              child: AppText(
                'Latest House polls?',
                style: context.bodyMedium.copyWith(color: AppColor.white),
              ),
            ),
          ),
          8.height,
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              constraints: BoxConstraints(maxWidth: 0.85.sw),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: AppColor.surfaceSubtle,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(4.r),
                ),
              ),
              child: AppText(
                '✦ MEG\nGeneric ballot: D +2.1, down from +3.4. 22 toss-up seats…',
                style: context.bodySmall.copyWith(
                  color: AppColor.textSecondary,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
