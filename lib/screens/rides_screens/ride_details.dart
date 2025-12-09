import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' as put;
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/apis/ride_apis.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/dashed_divider.dart';
import 'package:indrive/utilities/details_about_ride/details.dart';

class RideDetails extends StatefulWidget {
  const RideDetails({super.key});

  @override
  State<RideDetails> createState() => _RideDetailsState();
}

class _RideDetailsState extends State<RideDetails> {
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
            AppFonts.textPoppins(
              context,
              "Details",
              w * .05,
              FontWeight.w500,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.visible,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .03, vertical: w * .04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImages.customCard(
              context: context,
              containerWidth: double.infinity,
              blurRadius: 3,
              widget1: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .04,
                  vertical: w * .02,
                ),
                child: Details().riderDetails(context),
              ),
            ),
            SizedBox(height: w * .03),
            CustomText(
              text: "Ride Details",
              textFontWeight: FontWeight.w400,
              textFontSize: w * .038,
              textColor: ColorsList.titleTextColor,
            ),
            SizedBox(height: w * .02),
            CustomImages.customCard(
              containerHeight: w * .37,
              context: context,
              containerWidth: double.infinity,
              blurRadius: 2,
              widget1: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .04,
                  vertical: w * .04,
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .01,
                      ),
                      child: Details().rideLocations(context),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .02),
                      child: DashedDivider(color: ColorsList.subtitleTextColor),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .01,
                      ),
                      child: Details().rideCostDetails(context),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: w * .03),
            CustomText(
              text: "Invoice",
              textFontWeight: FontWeight.w400,
              textFontSize: w * .038,
              textColor: ColorsList.titleTextColor,
            ),
            SizedBox(height: w * .02),
            CustomImages.customCard(
              context: context,
              containerHeight: w * .45,
              containerWidth: double.infinity,
              widget1: Details().invoice(context),
            ),
            SizedBox(height: w * .02),
            Row(
              children: [
                Spacer(),
                Buttons(
                  buttonWidth: w * .24,
                  buttonHeight: w * .07,
                  borderRadius: w * .05,
                  buttonColor: ColorsList.scaffoldColor,
                  borderColor: ColorsList.linksTextColor,
                  onTap: () {},
                  buttonText: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * .005,
                      vertical: w * .01,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Download",
                          textColor: ColorsList.linksTextColor,
                          textFontSize: w * .03,
                          textFontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: w * .01),
                        Icon(
                          Icons.file_download_outlined,
                          size: w * .04,
                          color: ColorsList.linksTextColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
