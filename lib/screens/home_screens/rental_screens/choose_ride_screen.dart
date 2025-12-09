import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/home_screens/rental_screens/go_rentals.dart';
import 'package:indrive/screens/home_screens/rental_screens/payment_screens/payment_screen.dart';
import 'package:indrive/screens/home_screens/rental_screens/waiting_rider_screen.dart';
import 'package:indrive/utilities/bottomsheet/bottom_sheets.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/popup_screens/popup_screen.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

class ChooseRideScreen extends StatefulWidget {
  const ChooseRideScreen({super.key});

  @override
  State<ChooseRideScreen> createState() => _ChooseRideScreenState();
}

class _ChooseRideScreenState extends State<ChooseRideScreen> {
  Controllers acceptRideController = Get.find<Controllers>();
  late GoogleMapController mapController;

  // Default camera position (lat, lng)
  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(23.2599, 77.4126), // Example: Bhopal
    zoom: 14,
  );
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: _initialPosition,
                  mapType: MapType.normal, // normal, satellite, hybrid, terrain
                  myLocationEnabled: true, // user location show
                  myLocationButtonEnabled: true, // location button
                  zoomControlsEnabled: false,
                  onMapCreated: (GoogleMapController controller) {
                    mapController = controller;
                  },
                ),
                Positioned(
                      left: 5,
                      bottom: w * .85,
                      child: GestureDetector(
                        onTap: () {
                          //   clickButtonController.selectButtonIndex.value = 0;
                          Navigator.pop(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(color: Colors.black26, blurRadius: 4),
                            ],
                          ),
                          padding: EdgeInsets.all(w * .01),
                          child: CustomImages.images(
                            "assets/icons/arrowNewLeft.png",
                            w * .045,
                            w * .045,
                          ),
                        ),
                      ),
                    )
                    .animate()
                    .fade(duration: 1000.ms, curve: Curves.easeInOut)
                    .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                    ),

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    // width: double.infinity,
                    // height: w * 1.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(w * .05),
                        topRight: Radius.circular(w * .05),
                      ),
                      color: ColorsList.scaffoldColor,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .04,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CustomText(
                                text: "Pick your perfect ride.",
                                textColor: ColorsList.titleTextColor,
                                textFontSize: w * .04,
                                textFontWeight: FontWeight.w500,
                              )
                              .animate()
                              .fade(duration: 1000.ms, curve: Curves.easeInOut)
                              .scale(
                                begin: const Offset(0.95, 0.95),
                                end: const Offset(1, 1),
                              ),
                          SizedBox(height: w * .02),
                          //========================go rental container=========================
                          // SelectCab(
                          //   cabImage: "assets/images/miniCab.png",
                          //   cabName: "Mini",
                          //   cabCost: "₹150",
                          //   cabdropTime: "4:40 pm",
                          //   cabTime: "2 mins",
                          // ),
                          // SelectCab(
                          //   cabImage: "assets/images/premiumCab.png",
                          //   cabName: "Premium Cab",
                          //   cabCost: "₹150",
                          //   cabdropTime: "4:40 pm",
                          //   cabTime: "2 mins",
                          // ),
                          // SelectCab(
                          //   cabImage: "assets/images/evCab.png",
                          //   cabName: "Premium Cab",
                          //   cabCost: "₹150",
                          //   cabdropTime: "4:40 pm",
                          //   cabTime: "2 mins",
                          //   imageWidth: w*.2,
                          //   imageHeight: ,
                          // ),
                          //============================
                          GestureDetector(
                            onTap: () {
                              //   CustomNavigation.push(context, GoRentals());
                            },
                            child: Container(
                              width: double.infinity,
                              //color: ColorsList.locationBorderColor,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: ColorsList.locationBorderColor,
                                  width: 0.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    spreadRadius: 0.2,
                                    blurRadius: 0.2,
                                    color: ColorsList.locationBorderColor,
                                  ),
                                ],
                                color: ColorsList.scaffoldColor,
                              ),

                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w * .025,
                                  vertical: w * .025,
                                ),
                                child: Row(
                                  //  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomImages.images(
                                      "assets/images/miniCab.png",
                                      w * .15,
                                      w * .15,
                                    ),
                                    SizedBox(width: w * .02),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Go Rentals",
                                          style: TextStyle(
                                            fontSize: w * .044,
                                            color: ColorsList.titleTextColor,
                                          ),
                                          textAlign: TextAlign.end,
                                        ),
                                        SizedBox(height: w * .005),
                                        CustomText(
                                          text: "2 mins awa",
                                          textColor:
                                              ColorsList.subtitleTextColor,
                                          textFontSize: w * .03,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                        CustomText(
                                          text: "10 kilometers included",
                                          textColor:
                                              ColorsList.subtitleTextColor,
                                          textFontSize: w * .03,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "₹150",
                                              style: TextStyle(
                                                fontSize: w * .044,
                                                color:
                                                    ColorsList.titleTextColor,
                                              ),
                                              textAlign: TextAlign.start,
                                            ),
                                            CustomText(
                                              text: "₹101",
                                              textColor:
                                                  ColorsList.subtitleTextColor,
                                              textFontSize: w * .03,
                                              textFontWeight: FontWeight.w400,
                                            ),
                                            SizedBox(height: w * .01),
                                          ],
                                        ),
                                        SizedBox(height: w * .005),
                                        CustomText(
                                          text: "• Drop 4:40 pm",
                                          textColor:
                                              ColorsList.subtitleTextColor,
                                          textFontSize: w * .03,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                        SizedBox(height: w * .03),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: w * .03),
                          //========================payment button navigate to payment screen
                          GestureDetector(
                            onTap: () {
                              CustomNavigation.push(context, PaymentScreen());
                            },
                            child: Container(
                              width: double.infinity,
                              height: w * .12,
                              color: ColorsList.scaffoldColor,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w * .02,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CustomImages.images(
                                      "assets/icons/paymentIcon.png",
                                      w * .04,
                                      w * .04,
                                    ),
                                    SizedBox(width: w * .02),
                                    CustomText(
                                      text: "Payment",
                                      textColor: ColorsList.titleTextColor,
                                      textFontSize: w * .035,
                                      textFontWeight: FontWeight.w400,
                                    ),
                                    Spacer(),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: ColorsList.subtitleTextColor,
                                      size: w * .035,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Divider(),
                          GestureDetector(
                                onTap: () {
                                  //? botton sheet----------------------------------
                                  BottomSheets().vouchers(context);
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: w * .12,
                                  color: ColorsList.scaffoldColor,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: w * .02,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        CustomImages.images(
                                          "assets/icons/vouchersIcon.png",
                                          w * .04,
                                          w * .04,
                                        ),
                                        SizedBox(width: w * .02),
                                        CustomText(
                                          text: "Promos / Vouchers",
                                          textColor: ColorsList.titleTextColor,
                                          textFontSize: w * .035,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                        Spacer(),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          color: ColorsList.subtitleTextColor,
                                          size: w * .035,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .animate()
                              .fade(duration: 1000.ms, curve: Curves.easeInOut)
                              .scale(
                                begin: const Offset(0.95, 0.95),
                                end: const Offset(1, 1),
                              ),
                          SizedBox(height: w * .02),
                          // ===================button Confirm pick-up========================
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Buttons(
                              //   buttonWidth: w * .75,
                              //   borderRadius: w * .03,
                              //   onTap: () {
                              //     acceptRideController.accepRide.value = false;

                              //     CustomNavigation.push(
                              //       context,
                              //       WaitingRiderScreen(),
                              //     );
                              //   },
                              //   buttonText: CustomText(
                              //     text: "Confirm Pick-Up",
                              //     textFontSize: w * .045,
                              //     textFontWeight: FontWeight.w500,
                              //     textColor: ColorsList.mainButtonTextColor,
                              //   ),
                              // ),
                              AppButtons.solid(
                                    context: context,
                                    width: w * .75,
                                    text: "Confirm Pick-Up",
                                    onClicked: () {
                                      CustomNavigator.push(
                                        context,
                                        WaitingRiderScreen(),
                                        transition: TransitionType.slideLeft,
                                      );
                                    },
                                  )
                                  .animate()
                                  .fade(
                                    duration: 1000.ms,
                                    curve: Curves.easeInOut,
                                  )
                                  .scale(
                                    begin: const Offset(0.95, 0.95),
                                    end: const Offset(1, 1),
                                  ),
                              Buttons(
                                buttonWidth: w * .14,
                                buttonColor: ColorsList.mainButtonLightColor,
                                borderRadius: w * .03,
                                onTap: () {
                                  // acceptRideController.accepRide.value = false;
                                  // move to enter otp screen
                                  //   Navigator.push(context, MaterialPageRoute(builder: (context)=>EnterOtpScreen()));
                                  //?====== popup calendar for sechedule ride===//
                                  PopupScreen.calendarForSecheduleRide(context);
                                },
                                buttonText: CustomImages.images(
                                  "assets/icons/calendarIcon.png",
                                  w * .065,
                                  w * .065,
                                ),
                              ),
                            ],
                          ),
                          // Buttons(
                          //   onTap: () {
                          //     //? waiting for accept ride-------
                          //     acceptRideController.accepRide.value = false;

                          //     CustomNavigation.push(
                          //       context,
                          //       WaitingRiderScreen(),
                          //     );
                          //   },
                          //   buttonText: CustomText(
                          //     text: "Confirm Pick-Up",
                          //     textFontSize: w * .05,
                          //     textFontWeight: FontWeight.w500,
                          //     textColor: ColorsList.mainButtonTextColor,
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
