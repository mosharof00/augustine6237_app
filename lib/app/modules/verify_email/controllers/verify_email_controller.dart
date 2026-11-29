import 'dart:async';

import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/constants/otp_constants.dart';
import 'package:augustine6237/app/core/network/handle_exceptions.dart';
import 'package:augustine6237/app/data/repositories/auth_repository.dart';
import 'package:augustine6237/app/global/widgets/global_snackbar.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class VerifyEmailController extends GetxController {
  final IAuthRepository _authRepository = Get.find<IAuthRepository>();

  late final String email;
  final otpController = TextEditingController();
  final isLoading = false.obs;
  final isResending = false.obs;
  final remainingSeconds = OtpConstants.expirySeconds.obs;

  Timer? _expiryTimer;

  @override
  void onInit() {
    super.onInit();
    email = (Get.arguments is Map && Get.arguments['email'] != null)
        ? Get.arguments['email'].toString()
        : (Get.parameters['email'] ?? '');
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

  Future<void> onVerify([String? code]) async {
    if (isLoading.value) return;
    final token = (code ?? otpController.text).trim();
    if (email.isEmpty) {
      globalSnackBar(
        title: 'Missing email',
        message: 'Go back and register again.',
      );
      return;
    }
    if (token.length != 6) {
      globalSnackBar(
        title: 'Invalid code',
        message: 'Enter the 6-digit code from your email.',
      );
      return;
    }
    if (remainingSeconds.value <= 0) {
      globalSnackBar(
        title: 'Code expired',
        message: 'Request a new OTP, then try again.',
      );
      return;
    }

    try {
      isLoading.value = true;
      FocusManager.instance.primaryFocus?.unfocus();
      await _authRepository.verifyEmail(email: email, token: token);
      if (isClosed) return;
      globalSnackBar(
        title: 'Email verified',
        message: 'Sign in with your new account.',
      );
      Get.offAllNamed(Routes.LOGIN, arguments: {'email': email});
    } catch (e) {
      if (!isClosed) handleException(e, context: 'Verify Email');
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  Future<void> onResend() async {
    if (isResending.value || email.isEmpty) return;
    try {
      isResending.value = true;
      await _authRepository.resendVerificationEmail(email: email);
      if (isClosed) return;
      startExpiryCountdown();
      globalSnackBar(
        title: 'Code sent',
        message:
            'A new OTP was sent to $email. Valid for ${OtpConstants.expiryMinutes} minutes.',
      );
    } catch (e) {
      if (!isClosed) handleException(e, context: 'Resend OTP');
    } finally {
      if (!isClosed) isResending.value = false;
    }
  }

  @override
  void onClose() {
    _expiryTimer?.cancel();
    otpController.dispose();
    super.onClose();
  }
}
