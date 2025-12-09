import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:indrive/controllers/location_controller.dart';
import 'package:indrive/utilities/googlemap/google_map_widget.dart';
import 'package:location/location.dart' as loc;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/home_screens/location_screen.dart';
import 'package:indrive/screens/home_screens/rental_screens/rental_screen.dart';
import 'package:indrive/utilities/ads.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/custom_textfields/location_textfield.dart';
import 'package:indrive/utilities/details_about_ride/details.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

import '../../controllers/socket_controller.dart';
import '../apis/session_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final locationController = Get.put(
    LocationController()..getCurrentLocation(),
  );

  TextEditingController currentLocationController = TextEditingController();

  // late GoogleMapController mapController;
  GoogleMapController? mapController;
  SocketController socketController = Get.put(SocketController());

  @override
  @override
  void initState() {
    super.initState();
  }

  Future<void> onRefresh() async {
    await locationController.getCurrentLocation();
    await socketController.driverMarkers;
  }

  @override
  Widget build(BuildContext context) {
    print("tokenn${SessionManager.getToken()}");
    WidgetsBinding.instance.addPostFrameCallback((_) {
      locationController.getCurrentLocation();
      locationController.startLiveLocationUpdates();
      // runs once after build
    });
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    locationController.getCurrentLocation();
    currentLocationController.text = locationController.currentAddress.value;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: onRefresh,
          child: Stack(
            children: [
              // Top section: search bar + map
              Column(
                children: [
                  Container(
                    color: ColorsList.scaffoldColor,
                    padding: EdgeInsets.symmetric(horizontal: w * .03),
                    child: Column(
                      children: [
                        //   SizedBox(height: w * .02),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomImages.images(
                                  "assets/images/appName.png",
                                  w * .35,
                                  w * .15,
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

                            Icon(
                              Icons.notifications,
                              color: ColorsList.titleTextColor,
                              size: w * .07,
                            ),
                          ],
                        ),
                        SizedBox(height: w * .01),

                        Obx(() {
                              if (locationController
                                  .currentAddress
                                  .value
                                  .isNotEmpty) {
                                currentLocationController.text =
                                    locationController.currentAddress.value
                                        .toString();
                              }
                              print(
                                "locationController.currentPosition.value.toString()${locationController.currentAddress.value.toString()}",
                              );
                              return LocationTextfield(
                                onPressed: () async {
                                  //  await locationController.getCurrentLocation();

                                  CustomNavigator.push(
                                    context,
                                    LocationScreen(),
                                    transition: TransitionType.fade,
                                  );
                                },
                                address:
                                    locationController.currentAddress.value,
                                preffixImage: "assets/icons/search.png",
                                suffixImage: Icon(
                                  Icons.mic_none,
                                  size: w * .06,
                                ),
                                hintText:
                                    "Your ride starts here – where to?...",
                                additionalImage:
                                    "assets/images/greenLocation.png",
                                preffixhorizontalPadding: w * .03,
                              );
                            })
                            .animate()
                            .fade(duration: 1000.ms, curve: Curves.easeInOut)
                            .scale(
                              begin: const Offset(0.95, 0.95),
                              end: const Offset(1, 1),
                            ),
                        SizedBox(height: w * .02),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Obx(() {
                      final pos = locationController.currentPosition.value;
                      final LatLng? position =
                          locationController.currentPosition.value;

                      if (pos == null) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      // ⭐ Google-style light-blue accuracy circle
                      final Set<Circle> circles = {
                        Circle(
                          circleId: const CircleId("accuracyCircle"),
                          center: pos,
                          radius: locationController.accuracy.value,
                          fillColor: const Color(0x332196F3),
                          // Light blue 20%
                          strokeColor: const Color(0x552196F3),
                          // Border 35%
                          strokeWidth: 1,
                        ),
                      };
                      return GoogleMapWidget(
                        initialPosition: pos ?? const LatLng(23.2599, 77.4126),
                        markers: Set<Marker>.of(
                          socketController.driverMarkers.values,
                        ),
                        circles: circles,

                        onMapCreated: (controller) {
                          mapController = controller;

                          if (pos != null) {
                            controller.animateCamera(
                              CameraUpdate.newCameraPosition(
                                CameraPosition(target: pos, zoom: 16),
                              ),
                            );
                          }
                        },
                      );
                    }),
                  ),
                ],
              ),

              //? Draggable bottom sheet (white container with content)
              DraggableScrollableSheet(
                initialChildSize: 0.35, // initial visible part
                minChildSize: 0.35,
                maxChildSize: 0.83, // can expand almost full screen
                builder: (context, scrollController) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      // borderRadius: BorderRadius.vertical(
                      //   top: Radius.circular(w * 0.06),
                      // ),
                      //  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
                    ),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      physics: BouncingScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: w * .02,
                          vertical: w * .04,
                        ),
                        child: _buildInnerContent(w),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInnerContent(double w) {
    // Keep your current inner content exactly as it is
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFonts.textPoppins(
          context,
          "Booking Status",
          w * .04,
          FontWeight.w600,
          ColorsList.titleTextColor,
          TextAlign.start,
          TextOverflow.visible,
        ),
        SizedBox(height: w * .03),
        GestureDetector(
          onTap: () {},
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(w * .02),
              border: Border.all(color: ColorsList.textfieldBorderColorSe),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .04,
                    vertical: w * .02,
                  ),
                  child:
                      Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: w * .03),
                              Details().ridesLocations(context),
                              SizedBox(height: w * .04),
                              Details().ridesCostDetails(context),
                            ],
                          )
                          .animate()
                          .fade(duration: 1000.ms, curve: Curves.easeInOut)
                          .scale(
                            begin: const Offset(0.95, 0.95),
                            end: const Offset(1, 1),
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
                      top: BorderSide(color: ColorsList.textfieldBorderColorSe),
                    ),
                    color: ColorsList.greenButtonLightColor,
                  ),
                  child: Center(
                    child: AppFonts.textPoppins(
                      context,
                      "Paid • ₹1529",
                      w * .04,
                      FontWeight.w500,
                      ColorsList.greenButtonColor,
                      TextAlign.center,
                      TextOverflow.visible,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: w * .03),
        AppFonts.textPoppins(
          context,
          "Explore",
          w * .04,
          FontWeight.w600,
          ColorsList.titleTextColor,
          TextAlign.start,
          TextOverflow.visible,
        ),
        SizedBox(height: w * .03),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomImages.customCard(
                  containerWidth: w * .45,
                  context: context,
                  widget1: Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * .025),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomImages.images(
                          "assets/images/miniCab.png",
                          w * .15,
                          w * .15,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(height: w * .03),
                            Text(
                              "Mini",
                              style: TextStyle(
                                fontSize: w * .045,
                                color: ColorsList.titleTextColor,
                              ),
                              textAlign: TextAlign.end,
                            ),
                            SizedBox(
                              width: w * .25,
                              height: w * .1,
                              child: Text(
                                "Wherever you go, go smooth.",
                                style: TextStyle(
                                  fontSize: w * .032,
                                  color: ColorsList.subtitleTextColor,
                                ),
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
                .animate()
                .fade(duration: 1000.ms, curve: Curves.easeInOut)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                ),
            CustomImages.customCard(
                  containerWidth: w * .45,
                  context: context,
                  widget1: Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * .025),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomImages.images(
                          "assets/images/premiumCab.png",
                          w * .15,
                          w * .15,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            SizedBox(height: w * .021),
                            Text(
                              "Premium",
                              style: TextStyle(
                                fontSize: w * .043,
                                color: ColorsList.titleTextColor,
                              ),
                              textAlign: TextAlign.end,
                            ),
                            SizedBox(height: w * .01),
                            SizedBox(
                              width: w * .25,
                              height: w * .1,
                              child: Text(
                                "Luxury when you want it.",
                                style: TextStyle(
                                  fontSize: w * .03,
                                  color: ColorsList.subtitleTextColor,
                                ),
                                textAlign: TextAlign.end,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
                .animate()
                .fade(duration: 1000.ms, curve: Curves.easeInOut)
                .scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                ),
          ],
        ),
        //... keep all other content exactly the same (EVs, Ads, Rental card)
        Padding(
          padding: EdgeInsets.symmetric(vertical: w * .04),
          child: CustomImages.customCard(
            containerWidth: double.infinity,
            containerHeight: w * .2,
            context: context,
            widget1:
                Padding(
                      padding: EdgeInsets.symmetric(horizontal: w * .025),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomImages.images(
                            "assets/images/evCab.png",
                            w * .34,
                            w * .3,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              SizedBox(height: w * .035),
                              Text(
                                "EVs (go green)",
                                style: TextStyle(
                                  fontSize: w * .045,
                                  color: ColorsList.titleTextColor,
                                ),
                                textAlign: TextAlign.end,
                              ),
                              SizedBox(height: w * .01),
                              Text(
                                "Wherever you go, go smooth.",
                                style: TextStyle(
                                  fontSize: w * .03,
                                  color: ColorsList.subtitleTextColor,
                                ),
                                textAlign: TextAlign.end,
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fade(duration: 1000.ms, curve: Curves.easeInOut)
                    .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                    ),
          ),
        ),
        Ads(
          widget: CustomImages.images(
            "assets/images/adsImage.png",
            double.infinity,
            w * .3,
          ),
        ),

        SizedBox(height: w * .02),
        AppFonts.textPoppins(
          context,
          "Make your next journey simple",
          w * .053,
          FontWeight.w600,
          ColorsList.titleTextColor,
          TextAlign.start,
          TextOverflow.visible,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: w * .04),
          child: CustomImages.customCard(
            containerWidth: double.infinity,
            containerHeight: w * .32,
            context: context,
            widget1: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * .02,
                //  vertical: w * .02,
              ),
              child:
                  Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CustomImages.images(
                            "assets/images/rentalCar.png",
                            w * .28,
                            w * .28,
                          ),
                          SizedBox(width: w * .02),
                          SizedBox(
                            width: w * .6,
                            //  color: Colors.red,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: w * .02),
                                AppFonts.textPoppins(
                                  context,
                                  "Rental car",
                                  w * .042,
                                  FontWeight.w600,
                                  ColorsList.titleTextColor,
                                  TextAlign.start,
                                  TextOverflow.visible,
                                ),

                                SizedBox(height: w * .01),
                                AppFonts.textPoppins(
                                  context,
                                  "Choose rental options from 1 hour up to 12 hours.",
                                  w * .032,
                                  FontWeight.w400,
                                  ColorsList.subtitleTextColor,
                                  TextAlign.start,
                                  TextOverflow.visible,
                                ),
                                SizedBox(height: w * .02),
                                AppButtons.solid(
                                      context: context,
                                      width: w * .6,
                                      height: w * .09,
                                      // isLoading: authController.loading.value,
                                      text: "Rent now",
                                      onClicked: () {
                                        CustomNavigator.push(
                                          context,
                                          RentalScreen(),
                                        );
                                      },
                                      backgroundColor:
                                          ColorsList.buttonBlueColor,
                                      fontSize: w * .03,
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
                                // Buttons(
                                //   buttonHeight: w * .09,
                                //   buttonColor: ColorsList.buttonBlueColor,
                                //   onTap: () {
                                //     //? navigate to rental screen---------------------
                                //     CustomNavigation.push(
                                //       context,
                                //       RentalScreen(),
                                //     );
                                //   },
                                //   buttonText: AppFonts.textPoppins(
                                //     context,
                                //     "Rent now",
                                //     w * .03,
                                //     FontWeight.normal,
                                //     ColorsList.mainButtonTextColor,
                                //     TextAlign.center,
                                //     TextOverflow.visible,
                                //   ),
                                // ),
                                SizedBox(height: w * .01),
                              ],
                            ),
                          ),
                        ],
                      )
                      .animate()
                      .fade(duration: 1000.ms, curve: Curves.easeInOut)
                      .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1),
                      ),
            ),
          ),
        ),
        SizedBox(height: w * .05),
      ],
    );
  }
}
