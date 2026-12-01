import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/modules/bets/views/create_bet_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/main_page_controller.dart';

class MainPageView extends GetView<MainPageController> {
  const MainPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.onBackPressed();
      },
      child: Scaffold(
        key: controller.scaffoldKey,
        backgroundColor: AppColor.background,
        body: Obx(() {
          final index = controller.selectedIndex.value;
          // Create slot has no page — keep showing last real tab.
          final pageIndex = index == 2 ? 0 : index;
          return IndexedStack(
            index: pageIndex,
            children: controller.pages,
          );
        }),
        bottomNavigationBar: const _MeggramBottomNav(),
      ),
    );
  }
}

class _MeggramBottomNav extends GetView<MainPageController> {
  const _MeggramBottomNav();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selected = controller.selectedIndex.value;
      return Container(
        decoration: BoxDecoration(
          color: AppColor.surface,
          border: const Border(
            top: BorderSide(color: AppColor.borderSubtle, width: 1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home_rounded,
                  label: 'Home',
                  selected: selected == 0,
                  onTap: () => controller.changePage(0),
                ),
                _NavItem(
                  icon: Icons.explore_outlined,
                  activeIcon: Icons.explore,
                  label: 'Explore',
                  selected: selected == 1,
                  onTap: () => controller.changePage(1),
                ),
                _CreateFab(onTap: showMeggramCreateBetSheet),
                _NavItem(
                  icon: Icons.account_balance_wallet_outlined,
                  activeIcon: Icons.account_balance_wallet,
                  label: 'Wallet',
                  selected: selected == 3,
                  onTap: () => controller.changePage(3),
                ),
                _NavItem(
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  label: 'Profile',
                  selected: selected == 4,
                  onTap: () => controller.changePage(4),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _CreateFab extends StatelessWidget {
  const _CreateFab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52.w,
        height: 52.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColor.brandGradient,
          boxShadow: [
            BoxShadow(
              color: AppColor.brand.withValues(alpha: 0.45),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Icon(Icons.add_rounded, color: AppColor.white, size: 28.sp),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColor.brand : AppColor.textSecondary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        width: 64.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(selected ? activeIcon : icon, color: color, size: 22.sp),
            SizedBox(height: 2.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
