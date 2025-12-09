import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/differect_images/cricle_image.dart';

import '../../apis/ride_apis.dart';
import '../../models/get_ride_historyModel.dart';

class Details {
  //? about rider============================
  // final rideController = Get.find<RidesApiController>();
  Widget riderhistoryDetails(BuildContext context, Data item) {
    double w = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: w * .02),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CricleImage().circleImage(
              context,
              "assets/images/profileImage.png",
              circleSize: w * .06,
            ),
            SizedBox(width: w * .03),
            SizedBox(
              width: w * .35,
              // color: Colors.red,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: item.id.toString(),
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .04,
                    textFontWeight: FontWeight.w400,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.star_rate_rounded,
                        color: Colors.amber,
                        size: w * .04,
                      ),
                      CustomText(
                        text: "${item.driverId!.rating}",
                        textColor: ColorsList.subtitleTextColor,
                        textFontSize: w * .03,
                        textFontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: w * .05),
            SizedBox(
              width: w * .28,
              //color: Colors.red,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .005,
                  vertical: w * .005,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CustomImages.images(
                          "assets/icons/fulldateIcon.png",
                          w * .045,
                          w * .045,
                        ),
                        SizedBox(width: w * .02),
                        CustomText(
                          text: "12/09/2025",
                          textColor: ColorsList.subtitleTextColor,
                          textFontSize: w * .03,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        CustomImages.images(
                          "assets/icons/roundTrip.png",
                          w * .04,
                          w * .04,
                        ),
                        SizedBox(width: w * .02),
                        CustomText(
                          text: "Round Trip",
                          textColor: ColorsList.subtitleTextColor,
                          textFontSize: w * .035,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget ridehistoryLocations(BuildContext context, Data item) {
    double w = MediaQuery.of(context).size.width;
    return Column(
      children: [
        //? pickUp location history
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImages.images(
              "assets/images/greenLocation.png",
              w * .05,
              w * .05,
            ),
            SizedBox(width: w * .04),
            Expanded(
              child: CustomText(
                text:  item.startLocation!.address.toString(),
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .038,
                textFontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Divider(),
        //? drop location history
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImages.images(
              "assets/images/redLocation.png",
              w * .05,
              w * .05,
            ),
            SizedBox(width: w * .04),
            Expanded(
              child: CustomText(
                text: item.endLocation!.address.toString(),
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .038,
                textFontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  //? details about locations and also cost.....

  //? ride history=> cost---distance ---time
  Widget ridehistoryCostDetails(BuildContext context, Data item) {
    double w = MediaQuery.of(context).size.width;
    List cardDetailsIconList = [
      "assets/icons/totalCost.png",
      "assets/icons/routing.png",
      "assets/icons/clockIcon.png",
    ];
    List detailsList = [
      "${item.totalFare.toString()}₹",
      "${item.distance.toString()}km",
      "${item.duration.toString()}:00 Pm",
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(3, (index) {
        return Row(
          children: [
            CustomImages.images(
              cardDetailsIconList[index],
              //  "assets/icons/totalCost.png",
              w * .045,
              w * .045,
            ),
            SizedBox(width: w * .02),
            CustomText(
              text: detailsList[index],
              textColor: ColorsList.subtitleTextColor,
              textFontSize: w * .035,
              textFontWeight: FontWeight.w400,
            ),
          ],
        );
      }),
    );
  }

  Widget rideCostDetails(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    List cardDetailsIconList = [
      "assets/icons/totalCost.png",
      "assets/icons/routing.png",
      "assets/icons/clockIcon.png",
    ];
    List detailsList = ["₹85", "15.36km", "05:03 Pm"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(3, (index) {
        return Row(
          children: [
            CustomImages.images(
              cardDetailsIconList[index],
              //  "assets/icons/totalCost.png",
              w * .045,
              w * .045,
            ),
            SizedBox(width: w * .02),
            CustomText(
              text: detailsList[index],
              textColor: ColorsList.subtitleTextColor,
              textFontSize: w * .035,
              textFontWeight: FontWeight.w400,
            ),
          ],
        );
      }),
    );
  }

  Widget riderDetails(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: w * .02),

        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CricleImage().circleImage(
              context,
              "assets/images/profileImage.png",
              circleSize: w * .06,
            ),
            SizedBox(width: w * .03),
            SizedBox(
              width: w * .35,
              // color: Colors.red,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    text: "Aditya",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .04,
                    textFontWeight: FontWeight.w400,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.star_rate_rounded,
                        color: Colors.amber,
                        size: w * .04,
                      ),
                      CustomText(
                        text: "4.5",
                        textColor: ColorsList.subtitleTextColor,
                        textFontSize: w * .03,
                        textFontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: w * .05),
            SizedBox(
              width: w * .28,
              //color: Colors.red,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .005,
                  vertical: w * .005,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CustomImages.images(
                          "assets/icons/fulldateIcon.png",
                          w * .045,
                          w * .045,
                        ),
                        SizedBox(width: w * .02),
                        CustomText(
                          text: "12/09/2025",
                          textColor: ColorsList.subtitleTextColor,
                          textFontSize: w * .03,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        CustomImages.images(
                          "assets/icons/roundTrip.png",
                          w * .04,
                          w * .04,
                        ),
                        SizedBox(width: w * .02),
                        CustomText(
                          text: "Round Trip",
                          textColor: ColorsList.subtitleTextColor,
                          textFontSize: w * .035,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget rideLocations(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Column(
      children: [
        //? pickUp location history
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImages.images(
              "assets/images/greenLocation.png",
              w * .05,
              w * .05,
            ),
            SizedBox(width: w * .04),
            Expanded(
              child: CustomText(
                text: "Bus Sta Upas, Majestic, Bengaluru, Karnataka 560009",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .038,
                textFontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Divider(),
        //? drop location history
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImages.images(
              "assets/images/redLocation.png",
              w * .05,
              w * .05,
            ),
            SizedBox(width: w * .04),
            Expanded(
              child: CustomText(
                text: "Bus Sta Upas, Majestic, Bengaluru, Karnataka 560009",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .038,
                textFontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget invoice(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    List changesName = ["Ride Charge", "Booking Fees ", "Discount"];
    List chargesAmount = ["15.36", "42.00", "-29.00"];
    return Column(
      children: [
        SizedBox(height: w * .03),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .04, vertical: w * .01),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: "Total fare ",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .04,
                textFontWeight: FontWeight.w500,
              ),
              // CustomText(
              //   text: "74",
              //   textColor: ColorsList.titleTextColor,
              //   textFontSize: w * .04,
              //   textFontWeight: FontWeight.w500,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.currency_rupee,
                    size: w * .04,
                    color: ColorsList.titleTextColor,
                  ),
                  CustomText(
                    text: "74.00",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .04,
                    textFontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .04, vertical: w * .01),
          child: Column(
            children: List.generate(3, (index) {
              String amount = chargesAmount[index];
              bool isNegative = amount.startsWith("-");

              return Padding(
                padding: EdgeInsets.symmetric(vertical: w * .005),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: changesName[index],
                      textColor: ColorsList.titleTextColor,
                      textFontSize: w * .036,
                      textFontWeight: FontWeight.w400,
                    ),
                    Row(
                      children: [
                        if (isNegative)
                          CustomText(
                            text: "-",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .036,
                            textFontWeight: FontWeight.w400,
                          ),
                        Icon(
                          Icons.currency_rupee,
                          size: w * .036,
                          color: ColorsList.titleTextColor,
                        ),
                        CustomText(
                          text: isNegative ? amount.substring(1) : amount,
                          textColor: ColorsList.titleTextColor,
                          textFontSize: w * .036,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
        Divider(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .04),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: "Send Email",
                textColor: ColorsList.linksTextColor,
                textFontSize: w * .035,
                textFontWeight: FontWeight.w500,
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: ColorsList.linksTextColor,
                size: w * .035,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget ridesLocations(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Column(
      children: [
        //? pickUp location history
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImages.images(
              "assets/images/greenLocation.png",
              w * .05,
              w * .05,
            ),
            SizedBox(width: w * .04),
            Expanded(
              child: CustomText(
                text: "Bus Sta Upas, Majestic, Bengaluru, Karnataka 560009",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .038,
                textFontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Divider(),
        //? drop location history
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomImages.images(
              "assets/images/redLocation.png",
              w * .05,
              w * .05,
            ),
            SizedBox(width: w * .04),
            Expanded(
              child: CustomText(
                text: "Bus Sta Upas, Majestic, Bengaluru, Karnataka 560009",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .038,
                textFontWeight: FontWeight.w400,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget ridesCostDetails(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    List cardDetailsIconList = [
      "assets/icons/totalCost.png",
      "assets/icons/routing.png",
      "assets/icons/clockIcon.png",
    ];
    List detailsList = ["₹85", "15.36km", "05:03 Pm"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(3, (index) {
        return Row(
          children: [
            CustomImages.images(
              cardDetailsIconList[index],
              //  "assets/icons/totalCost.png",
              w * .045,
              w * .045,
            ),
            SizedBox(width: w * .02),
            CustomText(
              text: detailsList[index],
              textColor: ColorsList.subtitleTextColor,
              textFontSize: w * .035,
              textFontWeight: FontWeight.w400,
            ),
          ],
        );
      }),
    );
  }
}
