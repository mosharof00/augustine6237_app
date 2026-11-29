import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/modules/home/views/home_view.dart';
import 'package:augustine6237/app/modules/social/views/social_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

/// Home shell: Bets (default) + Social — R-018 / DEC-007.
class HomeHubView extends StatefulWidget {
  const HomeHubView({super.key});

  @override
  State<HomeHubView> createState() => _HomeHubViewState();
}

class _HomeHubViewState extends State<HomeHubView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          SafeArea(
            bottom: false,
            child: Material(
              color: AppColor.background,
              child: Center(
                child: TabBar(
                  controller: _tabs,
                  isScrollable: true,
                  tabAlignment: TabAlignment.center,
                  indicatorColor: AppColor.brand,
                  indicatorWeight: 2.5,
                  labelColor: AppColor.textPrimary,
                  unselectedLabelColor: AppColor.textSecondary,
                  labelStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: const [
                    Tab(text: 'Bets'),
                    Tab(text: 'Social'),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: const [
                HomeView(),
                SocialView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Simple snack for create FAB until P4.
void showCreateBetComingSoon() {
  Get.snackbar(
    'Create bet',
    'Create flow lands in P4 — shell entry is ready.',
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: AppColor.surface,
    colorText: AppColor.textPrimary,
    margin: EdgeInsets.all(12.w),
  );
}
