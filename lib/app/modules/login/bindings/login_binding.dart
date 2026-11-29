import 'package:get/get.dart';

import '../controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    // Always fresh — offAllNamed(LOGIN) after verify would otherwise reuse a
    // LoginController whose TextEditingControllers were already disposed.
    if (Get.isRegistered<LoginController>()) {
      Get.delete<LoginController>(force: true);
    }
    Get.put(LoginController());
  }
}
