import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indrive/apis/ride_apis.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/controllers/waiting_timer_controller.dart';
import 'package:indrive/screens/chat_screens/chat_screen.dart';
import 'package:indrive/screens/review_rating/review.dart';
import 'package:indrive/utilities/bottomsheet/bottom_sheets.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

import '../../../controllers/location_controller.dart';
import '../../../controllers/ride_accept_controller.dart';

class WaitingRiderScreen extends StatefulWidget {
  final selectedFare;
  const WaitingRiderScreen({super.key,  this.selectedFare});

  @override
  State<WaitingRiderScreen> createState() => _WaitingRiderScreenState();
}

class _WaitingRiderScreenState extends State<WaitingRiderScreen> {
  final WaitingTimerController waitingTimerController = Get.put(
    WaitingTimerController(),
  );
  RidesApiController accept = Get.put(RidesApiController());
  String imagePath = "";
  late GoogleMapController mapController;
  Controllers acceptRideController = Get.put(Controllers());
  LocationController lacation = Get.find<LocationController>();


  // Default camera position (lat, lng)
  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(23.2599, 77.4126), // Example: Bhopal
    zoom: 14,
  );

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    waitingTimerController.ensureTimerRunning();
    acceptRideController.accepRide.value = false;
  }

  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   waitingTimerController.ensureTimerRunning();
  // }

  // @override
  // void didUpdateWidget(covariant WaitingRiderScreen oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   waitingTimerController.ensureTimerRunning();
  // }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _initialPosition,
            mapType: MapType.normal, // normal, satellite, hybrid, terrain
            // myLocationEnabled: true, // user location show
            // myLocationButtonEnabled: true, // location button
            zoomControlsEnabled: false,
            onMapCreated: (GoogleMapController controller) {
              mapController = controller;
            },
          ),
          Obx(
            () => Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: acceptRideController.accepRide.value
                  // details bottom page=============================
                  ? acceptRide()
                  : Column(
                      // crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: w * .04,
                            vertical: w * .02,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: ColorsList.scaffoldColor,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: w * .03,
                                    vertical: w * .02,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      CustomImages.images(
                                        "assets/icons/timerClockIcon.png",

                                        w * .06,
                                        w * .06,
                                      ),
                                      Obx(() {
                                        final seconds = waitingTimerController
                                            .secondsRemaining
                                            .value;
                                        final formattedTime =
                                            "0:${seconds.toString().padLeft(2, '0')}";

                                        return
                                        // CustomText(
                                        //   text: formattedTime,
                                        //   textColor: ColorsList.titleTextColor,
                                        //   textFontSize: w * .035,
                                        //   textFontWeight: FontWeight.w500,
                                        // )
                                        AppFonts.textPoppins(
                                              context,
                                              formattedTime,
                                              w * .035,
                                              FontWeight.w500,
                                              ColorsList.titleTextColor,
                                              TextAlign.start,
                                              TextOverflow.ellipsis,
                                            )
                                            .animate()
                                            .fade(
                                              duration: 800.ms,
                                              curve: Curves.easeInOut,
                                            )
                                            .scale(
                                              begin: const Offset(0.95, 0.95),
                                              end: const Offset(1, 1),
                                            );
                                      }),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          // decoration: BoxDecoration(
                          //   borderRadius: BorderRadius.only(
                          //     topLeft: Radius.circular(10),
                          //     topRight: Radius.circular(10),
                          //   ),
                          color: ColorsList.scaffoldColor,
                          // ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * .04,
                              vertical: w * .04,
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: "Waiting for Rider to accept",
                                      textColor: ColorsList.titleTextColor,
                                      textFontSize: w * .03,
                                      textFontWeight: FontWeight.w500,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        acceptRideController.accepRide.value =
                                            true;
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: ColorsList.mainButtonColor,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: w * .01,
                                            vertical: w * .01,
                                          ),
                                          child: CustomText(
                                            text: "Trip Details",
                                            textColor:
                                                ColorsList.mainButtonColor,
                                            textFontSize: w * .025,
                                            textFontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget acceptRide() {
    double w = MediaQuery.of(context).size.width;
    final rideAcceptController = Get.find<RideAcceptController>();
    final otp = rideAcceptController.acceptedData['otp'].toString();
    return Obx(() {
      if (!acceptRideController.accepRide.value) {
        return SizedBox(); // Hide widget when false
      }
      String otp = (rideAcceptController.acceptedData['otp']?.toString() ?? "");
      otp = otp.padRight(4, "0");
      return Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: w * .03,
              vertical: w * .04,
            ),
            child: Container(
              width: double.infinity,
              height: w * .1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: ColorsList.iconGreyColor,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: w * .03),
                child: CustomText(
                  text: "Rider will arrive at your pickup point shortly!",
                  textColor: ColorsList.mainButtonTextColor,
                  textFontSize: w * .032,
                  textFontWeight: FontWeight.w400,
                  textalign: TextAlign.center,
                ),
              ),
            ),
          ),

          // BOTTOM CONTAINER //////////////////////////////////////////////////////////
          Container(
            color: ColorsList.scaffoldColor,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * .03,
                vertical: w * .04,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        text: "PIN",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                      SizedBox(width: w * .005),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(4, (index) {
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: w * .005),
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              border: Border.all(
                                color: ColorsList.mainBlurLightColor,
                              ),
                            ),
                            child: CustomText(
                              text: otp[index],
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .03,
                              textFontWeight: FontWeight.w500,
                            ),
                          );
                        }),
                      ),
                      Spacer(),

                      // DETAILS BUTTON
                      Buttons(
                        buttonWidth: w * .22,
                        buttonHeight: w * .07,
                        borderRadius: w * .05,
                        buttonColor: ColorsList.scaffoldColor,
                        borderColor: ColorsList.mainBlurLightColor,
                        onTap: () {
                          BottomSheets().shareLiveLocationBottomSheet(context);
                        },
                        buttonText: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: w * .005,
                            vertical: w * .01,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                Icons.share,
                                size: w * .04,
                                color: ColorsList.mainAppColor,
                              ),
                              SizedBox(width: w * .01),
                              CustomText(
                                text: "Details",
                                textColor: ColorsList.mainAppColor,
                                textFontSize: w * .03,
                                textFontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(width: w * .02),

                      // SAFETY BUTTON
                      Buttons(
                        buttonWidth: w * .2,
                        buttonHeight: w * .07,
                        borderRadius: w * .05,
                        buttonColor: ColorsList.scaffoldColor,
                        borderColor: ColorsList.mainBlurLightColor,
                        onTap: () {
                          BottomSheets().safetyBottomSheet(context);
                        },
                        buttonText: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: w * .005,
                            vertical: w * .01,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomImages.images(
                                "assets/icons/saftyIcon.png",
                                w * .04,
                                w * .04,
                              ),
                              SizedBox(width: w * .01),
                              CustomText(
                                text: "Safety",
                                textColor: ColorsList.mainAppColor,
                                textFontSize: w * .03,
                                textFontWeight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: w * .05),

                  // DRIVER DETAILS CARD ///////////////////////////////////////////
                  Container(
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
                        horizontal: w * .03,
                        vertical: w * .04,
                      ),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  radius: w * .055,
                                  backgroundColor: Colors.grey.shade300,
                                  backgroundImage:
                                      (imagePath != null &&
                                          imagePath.isNotEmpty)
                                      ? AssetImage(imagePath)
                                      : null,
                                  child:
                                      (imagePath == null || imagePath.isEmpty)
                                      ? Icon(
                                          Icons.person,
                                          size: w * .08,
                                          color: Colors.grey.shade700,
                                        )
                                      : null,
                                ),
                                SizedBox(width: w * .03),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: rideAcceptController.acceptedData['driver']?['name']??"",
                                      textColor: ColorsList.titleTextColor,
                                      textFontSize: w * .046,
                                      textFontWeight: FontWeight.w400,
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        color: ColorsList.dividerColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: w * .01,
                                          vertical: w * .002,
                                        ),
                                        child: GestureDetector(
                                          onTap: () {
                                            CustomNavigation.push(
                                              context,
                                              Review(),
                                            );
                                          },
                                          child: Row(
                                            children: [
                                              CustomText(
                                                text: "5.0",
                                                textColor:
                                                    ColorsList.titleTextColor,
                                                textFontSize: w * .025,
                                                textFontWeight: FontWeight.w400,
                                              ),
                                              SizedBox(width: w * .005),
                                              Icon(
                                                Icons.star_rate_rounded,
                                                color: Colors.amber,
                                                size: w * .03,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                Spacer(),

                                // CALL BUTTON
                                Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorsList.mainButtonLightColor,
                                  ),
                                  padding: EdgeInsets.all(w * .02),
                                  child: Icon(
                                    Icons.call,
                                    color: ColorsList.mainAppColor,
                                    size: w * .04,
                                  ),
                                ),

                                SizedBox(width: w * .02),

                                // CHAT BUTTON
                                GestureDetector(
                                  onTap: () {
                                    CustomNavigation.push(
                                      context,
                                      ChatScreen(),
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ColorsList.mainButtonLightColor,
                                    ),
                                    padding: EdgeInsets.all(w * .02),
                                    child: CustomImages.images(
                                      "assets/icons/messageIcon.png",
                                      w * .044,
                                      w * .044,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: w * .02),

                          // VEHICLE DETAILS //////////////////////////////////////////////////
                          Container(
                            decoration: BoxDecoration(
                              color: ColorsList.scaffoldOffWhiteColor,
                              borderRadius: BorderRadius.circular(w * .02),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: w * .03,
                                vertical: w * .04,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: CustomText(
                                          text: rideAcceptController.acceptedData['vehicle']?['model']??"",
                                          textColor: ColorsList.titleTextColor,
                                          textFontSize: w * .038,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      Flexible(
                                        child: CustomText(
                                          text: rideAcceptController.acceptedData['vehicle']?['plate']??"",
                                          textColor: ColorsList.titleTextColor,
                                          textFontSize: w * .038,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      CustomText(
                                        text: "233m away",
                                        textColor: ColorsList.subtitleTextColor,
                                        textFontSize: w * .028,
                                        textFontWeight: FontWeight.w400,
                                      ),

                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            w * .05,
                                          ),
                                          color: ColorsList.mainAppColor,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: w * .02,
                                            vertical: w * .005,
                                          ),
                                          child: CustomText(
                                            text: "1 min",
                                            textColor:
                                                ColorsList.mainButtonTextColor,
                                            textFontSize: w * .028,
                                            textFontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: w * .04),

                  // PICKUP / TRIP DETAILS ROW ///////////////////////////////////
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Pickup From",
                            textColor: ColorsList.subtitleTextColor,
                            textFontSize: w * .025,
                            textFontWeight: FontWeight.w400,
                          ),
                          CustomText(
                            text:lacation.currentAddress.value,
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .035,
                            textFontWeight: FontWeight.w400,
                          ),
                        ],
                      ),

                      GestureDetector(
                        onTap: () {
                          BottomSheets().tripDetails(context,totalfare:widget.selectedFare);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: ColorsList.mainButtonColor,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * .02,
                              vertical: w * .01,
                            ),
                            child: CustomText(
                              text: "Trip Details",
                              textColor: ColorsList.mainButtonColor,
                              textFontSize: w * .025,
                              textFontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    });
  }
}
