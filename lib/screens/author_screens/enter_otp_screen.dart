import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/utils.dart';
import 'package:indrive/apis/auth.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/controllers/otp_controller.dart';
import 'package:indrive/utilities/bottomnavbar/custom_bottom_nav_bar.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/custom_textfields/custom_otp_box.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

class EnterOtpScreen extends StatefulWidget {
  const EnterOtpScreen({super.key});

  @override
  State<EnterOtpScreen> createState() => _EnterOtpScreenState();
}

class _EnterOtpScreenState extends State<EnterOtpScreen> {
  String enteredOtp = "";
  Auth authCotroller = Get.find<Auth>();
  Controllers contentController = Get.find<Controllers>();
  final OtpController otpController = Get.put(OtpController(), permanent: true);
  @override
  void initState() {
    super.initState();
    contentController.maxheightReach.value = false;
    authCotroller.otpVerify.value = false;
    otpController.ensureTimerRunning();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    otpController.ensureTimerRunning();
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: w * .12),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: SizedBox(
                width: w * .07,
                height: w * .07,
                child: Image.asset("assets/icons/arrowLeft.png"),
              ),
            ),
            SizedBox(height: w * .02),
            AppFonts.textPoppins(
                  context,
                  "Verify Phone Number",
                  w * .06,
                  FontWeight.w600,
                  ColorsList.titleTextColor,
                  TextAlign.start,
                  TextOverflow.ellipsis,
                )
                .animate()
                .fade(duration: 1000.ms, curve: Curves.easeInOut)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                ),
            Obx(() {
              return AppFonts.textPoppins(
                    context,
                    "Please enter the 4 digit code sent to +91 ${authCotroller.phoneNumber} through SMS",
                    w * .042,
                    FontWeight.w400,
                    ColorsList.subtitleTextColor,
                    TextAlign.start,
                    TextOverflow.visible,
                    maxLines: 2,
                  )
                  .animate()
                  .fade(duration: 1000.ms, curve: Curves.easeInOut)
                  .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1, 1),
                  );
            }),
            SizedBox(height: w * .02),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * .07,
                vertical: w * .05,
              ),
              child: Column(
                children: [
                  //? otp boxes-------------------------------
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * .01),
                    child:
                        CustomOtpBox(
                              onOtpEntered: (otp) {
                                enteredOtp = otp;
                              },
                            )
                            .animate()
                            .fadeIn(duration: 900.ms, curve: Curves.easeInOut)
                            .slideY(
                              begin: 0.2,
                              end: 0,
                              duration: 800.ms,
                              curve: Curves.decelerate,
                            ),
                  ),
                  SizedBox(height: w * .02),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //     CustomText(
                  //       text: "Haven't got the confirmation code yet?",
                  //       textFontSize: w * .035,
                  //       textColor: ColorsList.subtitleTextColor,
                  //       textFontWeight: FontWeight.w400,
                  //     ),
                  //     SizedBox(width: w * .01),
                  //     CustomText(
                  //       text: "00:59",
                  //       textFontSize: w * .035,
                  //       textColor: ColorsList.subtitleTextColor,
                  //       textFontWeight: FontWeight.w400,
                  //     ),
                  //   ],
                  // ),
                  //? Timer ya Resend text
                  Obx(() {
                    if (otpController.secondsRemaining.value > 0) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppFonts.textPoppins(
                                context,
                                "Haven't got the confirmation code yet?",
                                w * .033,
                                FontWeight.w400,
                                ColorsList.subtitleTextColor,
                                TextAlign.center,
                                TextOverflow.ellipsis,
                              )
                              .animate()
                              .fade(duration: 1000.ms, curve: Curves.easeInOut)
                              .scale(
                                begin: const Offset(0.95, 0.95),
                                end: const Offset(1, 1),
                              ),
                          SizedBox(width: w * .01),
                          AppFonts.textPoppins(
                                context,
                                "00:${otpController.secondsRemaining.value.toString().padLeft(2, '0')}",
                                w * .035,
                                FontWeight.w400,
                                ColorsList.subtitleTextColor,
                                TextAlign.center,
                                TextOverflow.ellipsis,
                              )
                              .animate()
                              .fade(duration: 1000.ms, curve: Curves.easeInOut)
                              .scale(
                                begin: const Offset(0.95, 0.95),
                                end: const Offset(1, 1),
                              ),
                        ],
                      );
                    } else {
                      return GestureDetector(
                        onTap: otpController.resendCode,
                        child:
                            AppFonts.textPoppins(
                                  context,
                                  "Resend OTP",
                                  w * .035,
                                  FontWeight.w600,
                                  ColorsList.mainAppColor,
                                  TextAlign.center,
                                  TextOverflow.ellipsis,
                                )
                                .animate()
                                .fade(
                                  duration: 1000.ms,
                                  curve: Curves.easeInOut,
                                )
                                .scale(
                                  begin: const Offset(0.95, 0.95),
                                  end: const Offset(1, 1),
                                ),
                      );
                    }
                  }),
                ],
              ),
            ),

            Spacer(),

            Obx(
              () =>
                  AppButtons.solid(
                        context: context,
                        width: w,
                        isLoading: authCotroller.loading.value,
                        text: "Submit",
                        onClicked: () async {
                          await handleOtpSubmit();
                          // CustomNavigator.push(
                          //   context,
                          //   CustomBottomNavBar(),
                          //   transition: TransitionType.fade,
                          // );
                        },
                      )
                      .animate()
                      .fade(duration: 1000.ms, curve: Curves.easeInOut)
                      .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1),
                      ),
            ),
            SizedBox(height: w * .1),
          ],
        ),
      ),
    );
  }

  // hit apis
  Future<void> handleOtpSubmit() async {
    authCotroller.loading.value = true;

    await authCotroller.verifyOtpApi(enteredOtp);
    await authCotroller.getUserById();

    authCotroller.loading.value = false;

    if (authCotroller.otpVerify.value) {
      CustomNavigator.push(
        context,
        CustomBottomNavBar(),
        transition: TransitionType.fade,
      );
    } else {
      print("wrong otp");
    }
  }
}
