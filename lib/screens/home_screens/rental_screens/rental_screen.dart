import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/home_screens/rental_screens/choose_ride_screen.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

class RentalScreen extends StatefulWidget {
  const RentalScreen({super.key});

  @override
  State<RentalScreen> createState() => _RentalScreenState();
}

class _RentalScreenState extends State<RentalScreen> {
  Controllers controllers = Get.put(Controllers());
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      body: SafeArea(
        child: Column(
          children: [
            //custom app bar==================
            SizedBox(height: w * .02),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * .04),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //  SizedBox(width: w * .01),
                  GestureDetector(
                    onTap: () {
                      controllers.selectRentalHour.value = 1;
                      CustomNavigation.pop(context);
                    },
                    child: Icon(
                      Icons.arrow_back,
                      size: w * .07,
                      color: ColorsList.iconColor,
                    ),
                  ),
                  SizedBox(width: w * .03),
                  CustomText(
                    text: "Rental",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .055,
                    textFontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            SizedBox(height: w * .025),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorsList.textfieldBorderColorSe),
                  boxShadow: [BoxShadow(blurRadius: 0.1, spreadRadius: 0.1)],
                  color: ColorsList.scaffoldColor,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * .04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: w * .04),
                      CustomText(
                            text: "Select Your Rental Duration.",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .064,
                            textFontWeight: FontWeight.w500,
                          )
                          .animate()
                          .fade(duration: 1000.ms, curve: Curves.easeInOut)
                          .scale(
                            begin: const Offset(0.95, 0.95),
                            end: const Offset(1, 1),
                          ),
                      SizedBox(height: w * .05),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: w * .08,
                          // vertical: w * .06,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (controllers.selectRentalHour.value > 0) {
                                  controllers.selectRentalHour.value--;
                                }
                              },
                              child: CustomImages.images(
                                "assets/icons/subHour.png",
                                w * .12,
                                w * .12,
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Obx(
                                  () => CustomText(
                                    text:
                                        " ${controllers.selectRentalHour.value} Hour",
                                    textColor: ColorsList.titleTextColor,
                                    textFontSize: w * .11,
                                    textFontWeight: FontWeight.w500,
                                  ),
                                ),
                                CustomText(
                                  text: "10 Km Included",
                                  textColor: ColorsList.subtitleTextColor,
                                  textFontSize: w * .045,
                                  textFontWeight: FontWeight.w400,
                                ),
                                SizedBox(height: w * .01),
                              ],
                            ),
                            //=====
                            GestureDetector(
                              onTap: () {
                                controllers.selectRentalHour.value++;
                              },
                              child: CustomImages.images(
                                "assets/icons/addHour.png",
                                w * .12,
                                w * .12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: w * .055,
                          vertical: w * .1,
                        ),
                        child: CustomImages.images(
                          "assets/images/rentalImage.png",
                          w * 0.8,
                          w * 0.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * .04),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "Starting At",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .045,
                        textFontWeight: FontWeight.w500,
                      ),
                      Spacer(),
                      CustomText(
                        text: "₹168.00 ",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .045,
                        textFontWeight: FontWeight.w400,
                      ),
                      Column(
                        children: [
                          SizedBox(height: w * .04),
                          CustomText(
                            text: "₹126.00 ",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .045,
                            textFontWeight: FontWeight.w400,
                          ),
                          CustomText(
                            text: "₹${126.00}/hour",
                            textColor: ColorsList.subtitleTextColor,
                            textFontSize: w * .028,
                            textFontWeight: FontWeight.w300,
                          ),
                        ],
                      ),
                    ],
                  ),
                )
                .animate()
                .fade(duration: 1000.ms, curve: Curves.easeInOut)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * .04,
                vertical: w * .05,
              ),
              // child: Buttons(
              //   onTap: () {
              //     // move to enter otp screen
              //     //   Navigator.push(context, MaterialPageRoute(builder: (context)=>EnterOtpScreen()));
              //     //?======navigate to Choose ride screen===
              //     CustomNavigation.push(context, ChooseRideScreen());
              //   },
              //   buttonText: CustomText(
              //     text: "Choose a Ride",
              //     textFontSize: w * .05,
              //     textFontWeight: FontWeight.w500,
              //     textColor: ColorsList.mainButtonTextColor,
              //   ),
              // ),
              child:
                  AppButtons.solid(
                        context: context,
                        width: w,
                        text: "Choose a Ride",
                        onClicked: () {
                          CustomNavigator.push(
                            context,
                            ChooseRideScreen(),
                            transition: TransitionType.slideLeft,
                          );
                        },
                      )
                      .animate()
                      .fade(duration: 1000.ms, curve: Curves.easeInOut)
                      .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1),
                      ),
            ),
            SizedBox(height: w * .02),
          ],
        ),
      ),
    );
  }
}
