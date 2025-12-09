import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/screens/profile_screens/help_related_screens/ride_billing_screen.dart';
import 'package:indrive/screens/profile_screens/profile_payment_screen.dart';
import 'package:indrive/screens/profile_screens/refer_earn_screen.dart';
import 'package:indrive/screens/profile_screens/safety_screen.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  List imagesPathList = [
    "assets/icons/safetyProfileIcon.png",
    "assets/icons/rideBilling.png",
    "assets/icons/safetyProfileIcon.png",
    "assets/icons/accountApp.png",
    "assets/icons/referrals.png",
    "assets/icons/paymentWallet.png",
  ];
  List screenList = [
    ProfilePaymentScreen(),
    SafetyScreen(),
    ReferEarnScreen(),
    ProfilePaymentScreen(),
    SafetyScreen(),
    ReferEarnScreen(),
  ];
  //? help-screens

  List titleList = [
    "Safety & Security",
    "Ride & Billing",
    "Services",
    "Account & App",
    "Referrals",
    "Payment & Wallets",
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
              text: "Help",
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
            children: List.generate(6, (index) {
              return Column(
                children: [
                  index == 0 ? SizedBox(height: w * .02) : SizedBox.shrink(),
                  GestureDetector(
                    onTap: () {
                      index == 1
                          ? CustomNavigation.push(context, RideBillingScreen())
                          : null;
                    },
                    child: customMenuItemsButton(
                      imagesPathList[index],
                      titleList[index],

                      //? navigate screen=======================
                    ),
                  ),
                  index < 5
                      ? Divider(
                          indent: w * .13,
                          color: ColorsList.textfieldBorderColorSe,
                        )
                      : SizedBox.shrink(),
                  index == 5 ? SizedBox(height: w * .02) : SizedBox.shrink(),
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
    String imagePath,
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
            //  Image on left
            CustomImages.images(imagePath, w * .07, w * .07),
            SizedBox(width: w * 0.02),

            //Title
            CustomText(
              text: title,
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .04,
              textFontWeight: FontWeight.w400,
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
