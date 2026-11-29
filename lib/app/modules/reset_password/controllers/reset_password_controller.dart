import 'dart:async';

import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/constants/otp_constants.dart';
import 'package:augustine6237/app/core/network/handle_exceptions.dart';
import 'package:augustine6237/app/data/repositories/auth_repository.dart';
import 'package:augustine6237/app/global/widgets/global_snackbar.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class ResetPasswordController extends GetxController {
  final IAuthRepository _authRepository = Get.find<IAuthRepository>();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final isLoading = false.obs;
  final remainingSeconds = OtpConstants.expirySeconds.obs;

  Timer? _expiryTimer;

  @override
  void onInit() {
    super.onInit();
    final email = (Get.arguments is Map && Get.arguments['email'] != null)
        ? Get.arguments['email'].toString()
        : '';
    if (email.isNotEmpty) emailController.text = email;
    startExpiryCountdown();
  }

  void startExpiryCountdown([int seconds = OtpConstants.expirySeconds]) {
    _expiryTimer?.cancel();
    remainingSeconds.value = seconds;
    _expiryTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value <= 0) {
        timer.cancel();
        return;
      }
      remainingSeconds.value--;
    });
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    if (!GetUtils.isEmail(email)) return 'Enter a valid email';
    return null;
  }

  String? validateOtp(String? value) {
    final otp = value?.trim() ?? '';
    if (otp.length != 6) return 'Enter the 6-digit code';
    if (remainingSeconds.value <= 0) return 'Code expired — request a new one';
    return null;
  }

  String? validatePassword(String? value) {
    final pass = value ?? '';
    if (pass.isEmpty) return 'Password is required';
    if (pass.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? validateConfirm(String? value) {
    if ((value ?? '').isEmpty) return 'Please confirm your password';
    if (value != passwordController.text) return 'Passwords do not match';
    return null;
  }

  Future<void> onSubmit() async {
    if (isLoading.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    FocusManager.instance.primaryFocus?.unfocus();

    try {
      isLoading.value = true;
      final email = emailController.text.trim();
      await _authRepository.resetPassword(
        email: email,
        token: otpController.text.trim(),
        password: passwordController.text,
      );
      if (isClosed) return;
      globalSnackBar(
        title: 'Password updated',
        message: 'Sign in with your new password.',
      );
      Get.offAllNamed(Routes.LOGIN, arguments: {'email': email});
    } catch (e) {
      if (!isClosed) handleException(e, context: 'Reset Password');
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  @override
  void onClose() {
    _expiryTimer?.cancel();
    emailController.dispose();
    otpController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
