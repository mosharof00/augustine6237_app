import 'package:get/get.dart';

import '../controllers/verify_email_controller.dart';

class VerifyEmailBinding extends Bindings {
  @override
  void dependencies() {
    if (Get.isRegistered<VerifyEmailController>()) {
      Get.delete<VerifyEmailController>(force: true);
    }
    Get.put(VerifyEmailController());
  }
}
