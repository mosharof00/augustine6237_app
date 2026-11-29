import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/network/api_exception.dart';
import 'package:augustine6237/app/core/network/handle_exceptions.dart';
import 'package:augustine6237/app/data/repositories/auth_repository.dart';
import 'package:augustine6237/app/global/widgets/global_snackbar.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class ForgotPasswordController extends GetxController {
  final IAuthRepository _authRepository = Get.find<IAuthRepository>();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final isLoading = false.obs;

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    if (!GetUtils.isEmail(email)) return 'Enter a valid email';
    return null;
  }

  Future<void> onSubmit() async {
    if (isLoading.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final email = emailController.text.trim();
    try {
      isLoading.value = true;
      await _authRepository.forgotPassword(email: email);
      if (isClosed) return;
      globalSnackBar(
        title: 'Code sent',
        message: 'Check your email for the reset OTP.',
      );
      Get.toNamed(Routes.RESET_PASSWORD, arguments: {'email': email});
    } catch (e) {
      if (isClosed) return;
      if (e is ApiException) {
        final message = e.message.toLowerCase();
        if (message.contains('email not found') ||
            message.contains('not found')) {
          globalSnackBar(
            title: 'Email not found',
            message:
                'No account with that email. Register first, or check for typos.',
          );
          return;
        }
      }
      handleException(e, context: 'Forgot Password');
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
