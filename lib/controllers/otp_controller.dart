import 'dart:async';
import 'package:get/get.dart';
import 'package:indrive/apis/auth.dart';

class OtpController extends GetxController {
  Auth authController = Get.find<Auth>();
  var secondsRemaining = 59.obs;
  Timer? _timer;

  void startTimer() {
    // Cancel previous timer if any
    _timer?.cancel();

    secondsRemaining.value = 59;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void resendCode() async {
    await authController.sendOtpApi();
    print("Resend OTP clicked!");
    startTimer();
  }

  /// Called when screen reopens
  void ensureTimerRunning() {
    if (_timer == null || !_timer!.isActive) {
      startTimer();
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
