import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  // 6 controllers
  List<TextEditingController> controllers =
      List.generate(6, (index) => TextEditingController());

  // 6 focus nodes
  List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  // Combine OTP into one string
  String get otpCode => controllers.map((c) => c.text).join();
  showOtp() {
    print('here is the code');
    print(otpCode.toString());
  }

  // Move focus logic
  void handleInput(String value, int index, BuildContext context) {
    if (value.isNotEmpty && index < 5) {
      FocusScope.of(context).requestFocus(focusNodes[index + 1]);
    }

    if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(focusNodes[index - 1]);
    }
  }

  @override
  void onClose() {
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}
