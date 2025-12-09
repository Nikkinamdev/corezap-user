import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';

class SafetyScreen extends StatefulWidget {
  const SafetyScreen({super.key});

  @override
  State<SafetyScreen> createState() => _SafetyScreenState();
}

class _SafetyScreenState extends State<SafetyScreen> {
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
              text: "Safety",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .055,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "Your safety come first.",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .048,
              textFontWeight: FontWeight.w500,
            ),
            SizedBox(
              width: w * .8,
              //  color: Colors.amber,
              child: CustomText(
                text: "Every trip is protected with safety checks and alerts.",
                textColor: ColorsList.subtitleTextColor,
                textFontSize: w * .036,
                textFontWeight: FontWeight.w400,
              ),
            ),
            CustomImages.images("assets/images/safety.png", w * 1.0, w * 1.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: w * .055,
                  height: w * .055,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),

                    color: ColorsList.addBackgroundColor,
                  ),
                  child: Icon(
                    Icons.add,
                    color: ColorsList.mainButtonColor,
                    size: w * .045,
                  ),
                ),
                SizedBox(width: w * .02),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Add contact number",
                      textColor: ColorsList.titleTextColor,
                      textFontSize: w * .035,
                      textFontWeight: FontWeight.w400,
                    ),
                    CustomText(
                      text: "Add your contact number to stay connected.",
                      textColor: ColorsList.subtitleTextColor,
                      textFontSize: w * .03,
                      textFontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.arrow_forward_ios,
                  color: ColorsList.subtitleTextColor,
                  size: w * 0.03,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
