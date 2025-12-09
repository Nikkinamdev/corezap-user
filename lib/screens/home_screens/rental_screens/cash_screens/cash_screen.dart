import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_text.dart';

class CashScreen extends StatefulWidget {
  const CashScreen({super.key});

  @override
  State<CashScreen> createState() => _CashScreenState();
}

class _CashScreenState extends State<CashScreen> {
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomImages.images(
            "assets/images/buyCashImage.png",
            double.infinity,
            w * .7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                text: "₹150.0",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .06,
                textFontWeight: FontWeight.w500,
              ),
              SizedBox(width: w * .01),
              CustomText(
                text: "in cash",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .03,
                textFontWeight: FontWeight.w400,
              ),
            ],
          ),
          CustomText(
            text: "Please Pay your Rider",
            textColor: ColorsList.titleTextColor,
            textFontSize: w * .064,
            textFontWeight: FontWeight.w500,
          ),
          CustomText(
            text: "Thanks for riding! Please pay your rider",
            textColor: ColorsList.subtitleTextColor,
            textFontSize: w * .045,
            textFontWeight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}
