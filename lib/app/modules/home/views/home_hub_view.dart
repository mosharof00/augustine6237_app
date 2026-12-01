import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/theme/app_color.dart';
import 'package:augustine6237/app/modules/bets/views/create_bet_sheet.dart';
import 'package:augustine6237/app/modules/home/views/home_view.dart';
import 'package:augustine6237/app/modules/social/views/social_view.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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

/// Alias used by older call sites — opens P4 create sheet.
void showCreateBetComingSoon() => showMeggramCreateBetSheet();
