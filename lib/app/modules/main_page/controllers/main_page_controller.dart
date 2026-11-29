import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:augustine6237/app/core/utils/dialog_utils.dart';
import 'package:augustine6237/app/modules/home/views/home_hub_view.dart';
import 'package:augustine6237/app/modules/profile/views/profile_view.dart';
import 'package:augustine6237/app/modules/shell/views/shell_placeholder_view.dart';

class MainPageController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  /// 0 Home · 1 Explore · 2 Create (FAB) · 3 Wallet · 4 Profile
  final selectedIndex = 0.obs;

  final List<Widget> pages = const [
    HomeHubView(),
    ShellPlaceholderView(
      title: 'Explore',
      body: 'Search and trending topics will live here.',
      icon: Icons.explore_outlined,
    ),
    SizedBox.shrink(), // Create handled by FAB
    ShellPlaceholderView(
      title: 'Wallet',
      body: 'NGN balance and ledger land in P5 — shell entry is ready.',
      icon: Icons.account_balance_wallet_outlined,
    ),
    ProfileView(),
  ];

  void changePage(int index) {
    if (index == 2) {
      showCreateBetComingSoon();
      return;
    }
    selectedIndex.value = index;
  }

  bool _isExitDialogOpen = false;

  void onBackPressed() {
    if (scaffoldKey.currentState?.isDrawerOpen ?? false) {
      scaffoldKey.currentState?.closeDrawer();
      return;
    }
    if (_isExitDialogOpen) return;
    _isExitDialogOpen = true;

    DialogUtils.showDialog(
      context: Get.context!,
      dialogType: DialogType.question,
      title: 'Exit App',
      description: 'Are you sure you want to exit the app?',
      okText: 'Exit',
      cancelText: 'Cancel',
      okOnPress: SystemNavigator.pop,
      cancelOnPress: () {},
      onDismiss: () => _isExitDialogOpen = false,
    );
  }
}
