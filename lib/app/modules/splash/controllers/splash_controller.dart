import 'package:get/get.dart';

import '../../../core/config/app_config.dart';
import '../../../core/services/local_store_service.dart';
import '../../../core/utils/helper_utils.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  Future<void> setupApp() async {
    await Future.delayed(const Duration(seconds: 2));

    navigateToScreen();
  }

  Future<void> navigateToScreen() async {
    final isLoggedIn = await HelperUtils.checkLoginStatus()
        .timeout(const Duration(seconds: 5), onTimeout: () => false);

    if (isLoggedIn) {
      Get.offAllNamed(Routes.MAIN_PAGE);
      return;
    }
    if (!AppConfig.requireLogin) {
      Get.offAllNamed(Routes.MAIN_PAGE);
      return;
    }
    // First launch only — logout must not re-show onboarding.
    final seenOnboarding = await HiveService.getOnBoardShowed();
    Get.offAllNamed(seenOnboarding ? Routes.LOGIN : Routes.ONBOARDING);
  }

  @override
  void onInit() {
    setupApp();
    super.onInit();
  }
}
