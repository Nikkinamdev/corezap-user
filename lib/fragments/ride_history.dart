import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/screens/rides_screens/ride_details.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/details_about_ride/details.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

import '../apis/ride_apis.dart';

class RideHistory extends StatefulWidget {
  const RideHistory({super.key});

  @override
  State<RideHistory> createState() => _RideHistoryState();
}

class _RideHistoryState extends State<RideHistory> {
  final rideController = Get.put(RidesApiController());
  List cardDetailsIconList = [
    "assets/icons/totalCost.png",
    "assets/icons/routing.png",
    "assets/icons/clockIcon.png",
  ];
  List detailsList = ["₹85", "15.36km", "05:03 Pm"];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    rideController.getRideHistory(); // <-- API CALL
  }

  Widget build(BuildContext context) {
    double w = MediaQuery
        .of(context)
        .size
        .width;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .04),
          child: AppFonts.textPoppins(
            context,
            "My Rides",
            w * .05,
            FontWeight.w600,
            AppColors.black,
            TextAlign.center,
            TextOverflow.ellipsis,
          ),
        ),
      ),
      body:
      //? no rides==========================
      //Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     crossAxisAlignment: CrossAxisAlignment.center,
      //     children: [
      //       Padding(
      //         padding: EdgeInsets.symmetric(horizontal: w * .04),
      //         child: CustomImages.images(
      //           "assets/images/noRides.png",
      //           w * 1.0,
      //           w * .5,
      //         ),
      //       ),
      //       SizedBox(height: w * .03),
      //       CustomText(
      //         text: " No rides yet!",
      //         textColor: ColorsList.titleTextColor,
      //         textFontSize: w * .055,
      //         textFontWeight: FontWeight.w500,
      //       ),
      //       SizedBox(height: w * .01),
      //       CustomText(
      //         text: "Book now and enjoy the road ahead.",
      //         textColor: ColorsList.subtitleTextColor,
      //         textFontSize: w * .04,
      //         textFontWeight: FontWeight.w400,
      //       ),
      //     ],
      //   ),
      // ),
      //?======================rides history====context
      Obx(() {
        if (rideController.loading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (rideController.allHistory.isEmpty) {
          return Center(
            child: CustomText(
              text: "No Rides Found!",
              textColor: ColorsList.subtitleTextColor,
              textFontSize: w * .05,
            ),
          );
        }
        return ListView.builder(
          itemCount: rideController.allHistory.length,
          itemBuilder: (context, index) {
            final item = rideController.getRide;
            print("rideitemssssssssssssss${item.value.data?.first.id}");
            if (item.value.data == null || item.value.data!.isEmpty) {
              return Center(
                child: Text(""),
              );
            }

            if (index >= item.value.data!.length) {
              return SizedBox(); // prevents crash
            }

            final rideData = item.value.data![index];
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * .04,
                vertical: w * .02,
              ),
              child: GestureDetector(
                onTap: () {
                  //? navigate to details about ride===========================
                  CustomNavigation.push(context, RideDetails());
                },
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(w * .02),
                    border: Border.all(color: ColorsList.mainAppColor),
                    color: AppColors.white,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: w * .04,
                          vertical: w * .02,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            //? details about ride======================
                            Details().riderhistoryDetails(context, rideData),
                            SizedBox(height: w * .03),
                            Details().ridehistoryLocations(context, rideData),
                            SizedBox(height: w * .04),
                            //? ==================details like cost, distance and time==========
                            Details().ridehistoryCostDetails(context, rideData),
                          ],
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        height: w * .12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(w * .02),
                            bottomRight: Radius.circular(w * .02),
                          ),
                          border: Border(
                            top: BorderSide(
                              color: ColorsList.mainBlurLightColor,
                            ),
                          ),
                          color: ColorsList.mainButtonLightColor,
                        ),
                        child: Center(
                          child: CustomText(
                            text: "Repeat Ride",
                            textColor: ColorsList.mainAppColor,
                            textFontSize: w * .04,
                            textFontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
