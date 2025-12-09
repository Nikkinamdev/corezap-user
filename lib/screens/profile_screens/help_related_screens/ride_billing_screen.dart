import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';

import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';

class RideBillingScreen extends StatefulWidget {
  const RideBillingScreen({super.key});

  @override
  State<RideBillingScreen> createState() => _RideBillingScreenState();
}

class _RideBillingScreenState extends State<RideBillingScreen> {
  // List screenList = [
  //   ProfilePaymentScreen(),
  //   SafetyScreen(),
  //   ReferEarnScreen(),
  //   ProfilePaymentScreen(),
  //   SafetyScreen(),
  //   ReferEarnScreen(),
  // ];
  //? help-screens

  List titleList = [
    "How I can check the fare for a ride?",
    "How can I check the fare breakup for the ride?",
    "How do I apply coupon code for a ride?",
    "Where can I find my captain details?",
    "How can I contact my captain?",
    "How do ETA’s work?",
    "How do I use PIN to start my ride?",
    "How can I tip my captain?",
    "How to receive invoice in my email?",
    "I want to understand the charges in the invoice",
  ];
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        titleSpacing: w * .03,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                CustomNavigation.pop(context);
              },
              child: Icon(
                Icons.arrow_back,
                size: w * .07,
                color: ColorsList.iconColor,
              ),
            ),
            SizedBox(width: w * .02),
            CustomText(
              text: "Ride & Billing",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .05,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .025),
        child: Card(
          elevation: 1,
          color: ColorsList.scaffoldColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(titleList.length, (index) {
              return Column(
                children: [
                  index == 0 ? SizedBox(height: w * .02) : SizedBox.shrink(),
                  GestureDetector(
                    // onTap: () {
                    //   index == 1
                    //       ? CustomNavigation.push(context, RideBillingScreen())
                    //       : null;
                    // },
                    child: customMenuItemsButton(
                      titleList[index],

                      //? navigate screen=======================
                    ),
                  ),
                  index < titleList.length - 1
                      ? Divider(
                          indent: w * .04,
                          color: ColorsList.textfieldBorderColorSe,
                        )
                      : SizedBox.shrink(),
                  index == titleList.length - 1
                      ? SizedBox(height: w * .02)
                      : SizedBox.shrink(),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  //? method--
  Widget customMenuItemsButton(
    String title,
    //  Widget navigateScreen,
  ) {
    double w = MediaQuery.of(context).size.width;
    return Container(
      color: ColorsList.scaffoldColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .04, vertical: w * .02),
        child: Row(
          children: [
            //Title
            SizedBox(
              width: w * .78,
              // color: Colors.amber,
              child: CustomText(
                text: title,
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .046,
                textFontWeight: FontWeight.w400,
              ),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: ColorsList.subtitleTextColor,
              size: w * 0.04,
            ),
          ],
        ),
      ),
    );
  }
}
