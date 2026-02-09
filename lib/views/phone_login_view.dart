import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../controllers/auth_controller.dart';

class PhoneLoginView extends StatefulWidget {
  @override
  State<PhoneLoginView> createState() => _PhoneLoginViewState();
}

class _PhoneLoginViewState extends State<PhoneLoginView> {
  final auth = Get.find<AuthController>();
  final phoneController = TextEditingController();
  String? countryCode;
  String? phoneNumber;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phone Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Verify your number',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  IntlPhoneField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      hintText: 'Enter your phone number',
                      border: OutlineInputBorder(borderSide: BorderSide()),
                    ),
                    initialCountryCode: 'IN',
                    onChanged: (phone) {
                      countryCode = phone.countryCode;
                      phoneNumber = phone.number;
                    },
                    onCountryChanged: (country) {
                      countryCode = country.code;
                    },
                  ),
                  const SizedBox(height: 24),
                  Obx(
                    () => SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed:
                            (auth.isLoading.value || !auth.canSendOtp.value)
                                ? null
                                : () {
                                  if (phoneController.text.isEmpty ||
                                      (phoneNumber == null ||
                                          phoneNumber!.isEmpty)) {
                                    Get.snackbar(
                                      'Error',
                                      'Please enter your phone number',
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: Colors.red.shade50,
                                      colorText: Colors.red.shade900,
                                    );
                                    return;
                                  }
                                  final fullPhoneNumber =
                                      '${countryCode ?? '+91'}${phoneNumber ?? phoneController.text}';
                                  auth.sendOtp(fullPhoneNumber);
                                },
                        child:
                            auth.isLoading.value
                                ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                                : !auth.canSendOtp.value
                                ? Text('Wait ${auth.cooldownSeconds.value}s')
                                : const Text('Send OTP'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
