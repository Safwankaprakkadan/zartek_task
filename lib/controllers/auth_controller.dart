import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app_routes.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final isLoading = false.obs;
  final canSendOtp = true.obs;
  final cooldownSeconds = 0.obs;

  DateTime? _lastOtpRequestTime;
  static const int _minCooldownSeconds = 60;
  static const int _deviceBlockCooldownSeconds = 300;

  User? get user => _authService.currentUser;

  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;

      await _authService.signInWithGoogle();
      if (user != null) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        throw 'Sign-in failed, please try again';
      }
    } catch (e) {
      String errorMessage = e.toString();

      if (errorMessage.contains('PlatformException')) {
        if (errorMessage.contains('ApiException: 10')) {
          errorMessage =
              'Google Sign-In configuration error.\n\nPlease ensure:\n• SHA-1 fingerprint is added in Firebase Console\n• OAuth client is configured\n• google-services.json is updated';
        } else {
          errorMessage = errorMessage
              .replaceAll('PlatformException(', '')
              .replaceAll(')', '');
        }
      }

      Get.snackbar(
        'Login Failed',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade900,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendOtp(String phoneNumber) async {
    try {
      if (_lastOtpRequestTime != null) {
        final timeSinceLastRequest = DateTime.now().difference(
          _lastOtpRequestTime!,
        );
        if (timeSinceLastRequest.inSeconds < _minCooldownSeconds) {
          final remainingSeconds =
              _minCooldownSeconds - timeSinceLastRequest.inSeconds;
          Get.snackbar(
            'Please Wait',
            'Please wait $remainingSeconds seconds before requesting a new OTP',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.orange.shade50,
            colorText: Colors.orange.shade900,
          );
          return;
        }
      }

      if (phoneNumber.isEmpty || phoneNumber.trim().isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Please enter a valid phone number',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade50,
          colorText: Colors.red.shade900,
        );
        return;
      }

      final cleanedPhone = phoneNumber.trim();

      if (!cleanedPhone.startsWith('+') || cleanedPhone.length < 12) {
        Get.snackbar(
          'Invalid Phone Number',
          'Please enter a valid phone number with country code (e.g., +91XXXXXXXXXX)',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade50,
          colorText: Colors.red.shade900,
        );
        return;
      }

      isLoading.value = true;
      canSendOtp.value = false;
      _lastOtpRequestTime = DateTime.now();

      await _authService.sendOtp(
        phoneNumber: cleanedPhone,
        onCodeSent: (verificationId) {
          isLoading.value = false;
          _startCooldownTimer();
          Get.toNamed(AppRoutes.otp, arguments: verificationId);
        },
        onAutoVerify: (userCredential) {
          isLoading.value = false;
          canSendOtp.value = true;
          if (userCredential.user != null) {
            Get.offAllNamed(AppRoutes.home);
          } else {
            throw 'Authentication failed. Please try again.';
          }
        },
        onError: (error) {
          isLoading.value = false;

          // Check if it's a device block error
          if (error.startsWith('DEVICE_BLOCKED:')) {
            _startCooldownTimer(_deviceBlockCooldownSeconds);
            Get.snackbar(
              'Device Temporarily Blocked',
              'Your device has been temporarily blocked due to too many requests. Please wait 5 minutes before trying again.\n\nTip: Use Firebase test phone numbers for development.',
              snackPosition: SnackPosition.BOTTOM,
              duration: const Duration(seconds: 8),
              backgroundColor: Colors.red.shade100,
              colorText: Colors.red.shade900,
            );
          } else if (error.toLowerCase().contains('too many requests') ||
              error.toLowerCase().contains('quota') ||
              error.toLowerCase().contains('blocked') ||
              error.toLowerCase().contains('unusual activity')) {
            _startCooldownTimer(_deviceBlockCooldownSeconds);
            Get.snackbar(
              'Rate Limit Exceeded',
              'Too many requests detected. Please wait 5 minutes before trying again.\n\nTip: Use Firebase test phone numbers for development.',
              snackPosition: SnackPosition.BOTTOM,
              duration: const Duration(seconds: 8),
              backgroundColor: Colors.orange.shade50,
              colorText: Colors.orange.shade900,
            );
          } else {
            canSendOtp.value = true;
            Get.snackbar(
              'Phone Login Failed',
              error,
              snackPosition: SnackPosition.BOTTOM,
              duration: const Duration(seconds: 5),
              backgroundColor: Colors.red.shade50,
              colorText: Colors.red.shade900,
            );
          }
        },
      );
    } catch (e) {
      isLoading.value = false;
      canSendOtp.value = true;
      Get.snackbar(
        'Phone Login Failed',
        e.toString().replaceAll('Exception: ', '').replaceAll('Error: ', ''),
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade900,
      );
    }
  }

  void _startCooldownTimer([int? customSeconds]) {
    canSendOtp.value = false;
    final seconds = customSeconds ?? _minCooldownSeconds;
    cooldownSeconds.value = seconds;

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (cooldownSeconds.value > 0) {
        cooldownSeconds.value--;
        return true;
      } else {
        canSendOtp.value = true;
        return false;
      }
    });
  }

  Future<void> verifyOtp(String verificationId, String otp) async {
    try {
      if (otp.isEmpty || otp.trim().isEmpty) {
        Get.snackbar(
          'Validation Error',
          'Please enter the OTP code',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade50,
          colorText: Colors.red.shade900,
        );
        return;
      }

      if (otp.trim().length < 6) {
        Get.snackbar(
          'Invalid OTP',
          'Please enter a valid 6-digit OTP code',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade50,
          colorText: Colors.red.shade900,
        );
        return;
      }

      isLoading.value = true;

      await _authService.verifyOtp(verificationId: verificationId, otp: otp);

      if (user != null) {
        Get.offAllNamed(AppRoutes.home);
      } else {
        throw 'Verification failed. Please try again.';
      }
    } catch (e) {
      String errorMessage = e.toString();

      errorMessage = errorMessage
          .replaceAll('Exception: ', '')
          .replaceAll('Error: ', '')
          .replaceAll('FirebaseAuthException: ', '');

      Get.snackbar(
        'OTP Verification Failed',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade900,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    Get.offAllNamed(AppRoutes.login);
  }
}
