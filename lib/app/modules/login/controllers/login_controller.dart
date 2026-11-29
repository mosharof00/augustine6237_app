import 'package:flutter/material.dart';
import 'package:augustine6237/app/core/network/api_exception.dart';
import 'package:augustine6237/app/core/network/handle_exceptions.dart';
import 'package:augustine6237/app/core/services/local_store_service.dart';
import 'package:augustine6237/app/core/utils/helper_utils.dart';
import 'package:augustine6237/app/data/repositories/auth_repository.dart';
import 'package:augustine6237/app/global/widgets/global_snackbar.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final IAuthRepository _authRepository = Get.find<IAuthRepository>();

  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final rememberMe = true.obs;
  final isLoading = false.obs;
  final needsVerification = false.obs;

  @override
  void onInit() {
    super.onInit();
    final email = (Get.arguments is Map && Get.arguments['email'] != null)
        ? Get.arguments['email'].toString()
        : '';
    if (email.isNotEmpty) emailController.text = email;
  }

  void toggleRememberMe() => rememberMe.value = !rememberMe.value;

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email is required';
    if (!GetUtils.isEmail(email)) return 'Enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if ((value ?? '').isEmpty) return 'Password is required';
    return null;
  }

  void goToVerifyEmail() {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      globalSnackBar(
        title: 'Email required',
        message: 'Enter your email first.',
      );
      return;
    }
    Get.toNamed(Routes.VERIFY_EMAIL, arguments: {'email': email});
  }

  Future<void> onLogin() async {
    if (isLoading.value) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    FocusManager.instance.primaryFocus?.unfocus();
    needsVerification.value = false;

    try {
      isLoading.value = true;
      final response = await _authRepository.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      final data = response.data;
      final token = data?.accessToken;
      final userId = data?.userId;

      if (response.success != true ||
          token == null ||
          token.isEmpty ||
          userId == null ||
          userId.isEmpty) {
        globalSnackBar(
          title: 'Login Failed',
          message: response.message ?? 'Unable to login. Please try again.',
        );
        return;
      }

      await HelperUtils.setUser(
        userId: userId,
        token: token,
        role: data?.type,
        persist: rememberMe.value,
      );
      HiveService.setOnBoardShowed(true);

      Get.offAllNamed(Routes.MAIN_PAGE);
    } catch (e) {
      if (e is ApiException) {
        final message = e.message.toLowerCase();
        if (message.contains('verify your email')) {
          needsVerification.value = true;
          globalSnackBar(
            title: 'Email not verified',
            message: 'Enter the OTP we sent, then sign in.',
            durationInSeconds: 3,
          );
          Get.toNamed(
            Routes.VERIFY_EMAIL,
            arguments: {'email': emailController.text.trim()},
          );
          return;
        }
        if (message.contains('incorrect email or password') ||
            message.contains('password not matched') ||
            message.contains('email not found') ||
            message.contains('unauthorized')) {
          globalSnackBar(
            title: 'Login Failed',
            message: 'Incorrect email or password.',
          );
          return;
        }
      }
      handleException(e, context: 'Login');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    FocusManager.instance.primaryFocus?.unfocus();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
