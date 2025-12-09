import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/utils.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/home_screens/rental_screens/cash_screens/cash_screen.dart';
import 'package:indrive/screens/home_screens/rental_screens/payment_screens/payment_screen.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/dashed_divider.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';

class RideCompleted extends StatefulWidget {
  const RideCompleted({super.key});

  @override
  State<RideCompleted> createState() => _RideCompletedState();
}

class _RideCompletedState extends State<RideCompleted> {
  String imagePath = "assets/images/profileImage.png";
  Controllers checkBoxController = Get.find<Controllers>();
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .03, vertical: w * .08),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                //  height: w * .2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),

                  boxShadow: [
                    BoxShadow(
                      blurRadius: 1,
                      spreadRadius: 0.5,
                      color: Colors.grey.shade200,
                    ),
                  ],
                  color: ColorsList.scaffoldColor,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .02,
                    vertical: w * .04,
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: w * .15,
                        backgroundColor: Colors.grey.shade300,
                        backgroundImage:
                            imagePath != null && imagePath.isNotEmpty
                            ? AssetImage(imagePath) //  NetworkImage(imageUrl)
                            : null,
                        child: (imagePath == null || imagePath.isEmpty)
                            ? Icon(
                                Icons.person,
                                size: w * .08,
                                color: Colors.grey.shade700,
                              )
                            : null,
                      ),
                      SizedBox(height: w * .03),
                      CustomText(
                        text: "Amaan Shaikh",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .042,
                        textFontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: w * .02),
                      Container(
                        width: w * .4,
                        height: w * .1,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: ColorsList.greenButtonColor,
                          ),
                          borderRadius: BorderRadius.circular(w * .05),
                          color: ColorsList.greenButtonLightColor,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: w * .01,
                            vertical: w * .01,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(w * .05),
                                  color: ColorsList.greenButtonColor,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(w * .01),
                                  child: Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                    size: w * .04,
                                  ),
                                ),
                              ),
                              SizedBox(width: w * .01),
                              CustomText(
                                text: "Ride Completed",
                                textColor: ColorsList.greenButtonColor,
                                textFontSize: w * .035,
                                textFontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: w * .04),
                      DashedDivider(color: Colors.grey.shade200),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: w * .03,
                          vertical: w * .02,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Total fare",
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .04,
                              textFontWeight: FontWeight.w400,
                            ),
                            Spacer(),
                            Icon(
                              Icons.currency_rupee_outlined,
                              color: ColorsList.titleTextColor,
                              size: w * .04,
                            ),
                            CustomText(
                              text: "150",
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .04,
                              textFontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),
                      // CustomText(
                      //   text: "Amaan Shaikh ",
                      //   textColor: ColorsList.titleTextColor,
                      //   textFontSize: w * .03,
                      //   textFontWeight: FontWeight.w500,
                      // ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: w * .04),
              CustomText(
                text: "Select a payment method to pay Amaan Shaikh",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .045,
                textFontWeight: FontWeight.w400,
              ),
              SizedBox(height: w * .03),
              Container(
                width: double.infinity,
                //  height: w * .2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(w * .02),

                  boxShadow: [
                    BoxShadow(
                      blurRadius: 1,
                      spreadRadius: 0.5,
                      color: Colors.grey.shade200,
                    ),
                  ],
                  color: ColorsList.scaffoldColor,
                ),
                child: Column(
                  children: [
                    //? payment mode=================================
                    SizedBox(height: w * .02),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .02,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImages.images(
                            "assets/icons/paymentIcon.png",
                            w * .05,
                            w * .05,
                          ),
                          SizedBox(width: w * .02),
                          CustomText(
                            text: "Cash",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .045,
                            textFontWeight: FontWeight.w400,
                          ),
                          Spacer(),
                          Obx(
                            () => GestureDetector(
                              onTap: () {
                                checkBoxController.paymentOtherCheck.value =
                                    false;
                                if (checkBoxController.paymentCashCheck.value) {
                                  checkBoxController.paymentCashCheck.value =
                                      false;
                                } else {
                                  checkBoxController.paymentCashCheck.value =
                                      true;
                                }

                                // checkBoxController.checkBoxUpdate(
                                //   checkBoxController.checkBox,
                                // );
                              },
                              child:
                                  checkBoxController.paymentCashCheck.value ==
                                      false
                                  ? Container(
                                      width: w * .06,
                                      height: w * .06,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color:
                                              ColorsList.textfieldBorderColorSe,
                                        ),
                                        color: Colors.white,
                                      ),
                                    )
                                  : Container(
                                      width: w * .06,
                                      height: w * .06,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color:
                                            ColorsList.textfieldBorderColorSe,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(w * .015),
                                        child: CircleAvatar(
                                          radius: w * .02,
                                          backgroundColor:
                                              ColorsList.mainAppColor,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .02,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImages.images(
                            "assets/icons/qrIcon.png",
                            w * .05,
                            w * .05,
                          ),
                          SizedBox(width: w * .02),
                          CustomText(
                            text: "Other",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .045,
                            textFontWeight: FontWeight.w400,
                          ),
                          Spacer(),
                          Obx(
                            () => GestureDetector(
                              onTap: () {
                                checkBoxController.paymentCashCheck.value =
                                    false;
                                if (checkBoxController
                                    .paymentOtherCheck
                                    .value) {
                                  checkBoxController.paymentOtherCheck.value =
                                      false;
                                } else {
                                  checkBoxController.paymentOtherCheck.value =
                                      true;
                                }

                                // checkBoxController.checkBoxUpdate(
                                //   checkBoxController.checkBox,
                                // );
                              },
                              child:
                                  checkBoxController.paymentOtherCheck.value ==
                                      false
                                  ? Container(
                                      width: w * .06,
                                      height: w * .06,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color:
                                              ColorsList.textfieldBorderColorSe,
                                        ),
                                        color: Colors.white,
                                      ),
                                    )
                                  : Container(
                                      width: w * .06,
                                      height: w * .06,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color:
                                            ColorsList.textfieldBorderColorSe,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(w * .015),
                                        child: CircleAvatar(
                                          radius: w * .02,
                                          backgroundColor:
                                              ColorsList.mainAppColor,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: w * .02),
                  ],
                ),
              ),
              Spacer(),
              // Buttons(
              //   borderRadius: w * .05,
              //   buttonHeight: w * .1,
              //   //? navigate
              //   onTap: () {
              //     if (checkBoxController.paymentCashCheck.value) {
              //       CustomNavigation.push(context, CashScreen());
              //     } else if (checkBoxController.paymentOtherCheck.value) {
              //       CustomNavigation.push(context, PaymentScreen());
              //     } else {
              //       print("please select any payment method");
              //     }
              //   },
              //   buttonText: CustomText(
              //     text: "Next",
              //     textColor: ColorsList.mainButtonTextColor,
              //     textFontSize: w * .045,
              //     textFontWeight: FontWeight.w400,
              //   ),
              // ),
              AppButtons.solid(
                    context: context,
                    isFullWidth: true,
                    text: "Next",
                    onClicked: () {
                      if (checkBoxController.paymentCashCheck.value) {
                        CustomNavigation.push(context, CashScreen());
                      } else if (checkBoxController.paymentOtherCheck.value) {
                        CustomNavigation.push(context, PaymentScreen());
                      } else {
                        print("please select any payment method");
                      }
                    },
                    radius: w * .06,
                    height: w * .12,
                  )
                  .animate()
                  .fade(duration: 800.ms, curve: Curves.easeInOut)
                  .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1, 1),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
