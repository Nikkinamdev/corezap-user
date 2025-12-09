import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indrive/apis/order_apis.dart';
import 'package:indrive/apis/promocode_api.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/controllers/location_controller.dart';

import 'package:indrive/screens/home_screens/rental_screens/payment_screens/payment_screen.dart';
import 'package:indrive/screens/home_screens/rental_screens/waiting_rider_screen.dart';
import 'package:indrive/utilities/bottomsheet/bottom_sheets.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/custom_textfields/location_input_textfield.dart';
import 'package:indrive/utilities/select_cab.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';

import '../../../apis/ride_apis.dart';

class GoRentals extends StatefulWidget {
  const GoRentals({super.key});

  @override
  State<GoRentals> createState() => _GoRentalsState();
}

class _GoRentalsState extends State<GoRentals> {
  Controllers acceptRideController = Get.put(Controllers());
  LocationController locationController = Get.find<LocationController>();
  late GoogleMapController mapController;
  RidesApiController ridesController = Get.find<RidesApiController>();
  OrderApisController orderApisController = Get.put(OrderApisController());

  // Default camera position (lat, lng)
  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(23.2599, 77.4126), // Example: Bhopal
    zoom: 14,
  );
  PromoCodeApi promocodeId = Get.put(PromoCodeApi());

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldlightColor,
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: w * .65,
            child: GoogleMap(
              initialCameraPosition: _initialPosition,
              mapType: MapType.normal,
              // normal, satellite, hybrid, terrain
              myLocationEnabled: true,
              // user location show
              myLocationButtonEnabled: true,
              // location button
              zoomControlsEnabled: false,
              onMapCreated: (GoogleMapController controller) {
                mapController = controller;
              },
            ),
          ),
          //=================
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  Container(
                    height: w * .38,
                    // decoration: BoxDecoration(
                    // borderRadius: BorderRadius.only(
                    //   topLeft: Radius.circular(w * .05),
                    //   topRight: Radius.circular(w * .05),
                    // ),
                    color: ColorsList.scaffoldColor,
                    //  ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .04,
                      ),
                      child: Obx(
                        () => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LocationInputTextfield(
                              address:
                                  TextEditingController(
                                      text: locationController
                                          .currentAddress
                                          .value,
                                    )
                                    ..selection = TextSelection.fromPosition(
                                      TextPosition(
                                        offset: locationController
                                            .currentAddress
                                            .value
                                            .length,
                                      ),
                                    ),
                              onPressed: () {},
                              preffixImage: "assets/images/greenLocation.png",
                              hintText: "Your Current Location",
                            ),
                            SizedBox(height: w * .02),
                            LocationInputTextfield(
                              address:
                                  TextEditingController(
                                      text:
                                          locationController.dropAddress.value,
                                    )
                                    ..selection = TextSelection.fromPosition(
                                      TextPosition(
                                        offset: locationController
                                            .dropAddress
                                            .value
                                            .length,
                                      ),
                                    ),
                              onPressed: () {},
                              preffixImage: "assets/images/redLocation.png",
                              hintText: "Your Current Location",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: w * .02),
                  //=============
                  Container(
                    color: ColorsList.scaffoldColor,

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
                          ),
                          SizedBox(height: w * .02),

                          //?========================go rental container=========================
                          Obx(() {
                            if (ridesController.loading.value) {
                              return Center(child: CircularProgressIndicator());
                            }

                            final vehicleList =
                                ridesController.getvehicle.value.categories;

                            if (vehicleList == null || vehicleList.isEmpty) {
                              return Center(
                                child: Text("No vehicles available"),
                              );
                            }

                            return Column(
                              children: List.generate(vehicleList.length, (index) {
                                final v = vehicleList[index];

                                // Parse total fare and discount safely
                                double fare = v.totalFare?.totalFare ?? 0;
                                double discount = double.tryParse(promocodeId.discountAmount.toString()) ?? 0;

                                // Apply discount only if fare > 200
                                double finalFare = fare > 200 ? (fare - discount) : fare;
                                print("aaaaaaaa${finalFare}");
                                print("aaaaaaaa${acceptRideController.selectedFare}");
                                print("dissssssaaaaaaaa${discount}");
                                return GestureDetector(
                                  onTap: () {
                                    acceptRideController.selectedCabIndex.value = index;

                                    // store distance / duration / fare
                                    acceptRideController.selectedDistance.value =
                                        v.totalFare?.distance?.toString() ?? "0";
                                    acceptRideController.selectedDuration.value =
                                        v.totalFare?.duration?.toString() ?? "0";
                                    acceptRideController.selectedFare.value = fare.toString();
                                    acceptRideController.selectedweather.value =
                                        v.totalFare?.weather?.condition?.toString() ?? "";
                                    acceptRideController.traffic.value =
                                        v.totalFare?.traffic?.level?.toString() ?? "";
                                    acceptRideController.vehicletype.value = v.sId.toString();
                                  },
                                  child: SelectCab(
                                    cabImage:
                                    "https://leadkart.in-maa-1.linodeobjects.com/${v.image}",
                                    cabName: v.name ?? "",
                                    cabCost: "₹${finalFare.toStringAsFixed(2)}",
                                    cabdropTime: "${v.totalFare?.duration ?? ""}",
                                    cabTime: "${v.totalFare?.duration ?? ""}",
                                    isSelected: acceptRideController.selectedCabIndex.value == index,
                                  ),
                                );
                              }),
                            );

                          }),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: w * .04),
                  Container(
                    height: w * .46,
                    // decoration: BoxDecoration(
                    // borderRadius: BorderRadius.only(
                    //   topLeft: Radius.circular(w * .05),
                    //   topRight: Radius.circular(w * .05),
                    // ),
                    color: ColorsList.scaffoldColor,
                    //  ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * .04,
                        vertical: w * .01,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              CustomNavigation.push(context, PaymentScreen());
                            },
                            child: Container(
                              width: double.infinity,
                              height: w * .1,
                              color: Colors.white,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w * .04,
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
                              BottomSheets().vouchers(context);
                            },
                            child: Container(
                              width: double.infinity,
                              height: w * .1,
                              color: Colors.white,
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w * .04,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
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
                          ),
                          SizedBox(height: w * .02),

                          AppButtons.solid(
                            context: context,
                            isFullWidth: true,
                            text: "Book",
                            onClicked: () async {
                              String appliedPromo =
                              (int.tryParse(acceptRideController.selectedFare.value) ?? 0) <= 200
                                  ? ""
                                  : promocodeId.savePromocode.toString();

                              await orderApisController.orderBook(
                                acceptRideController.vehicletype.value,
                                locationController.currentPosition.value!.latitude.toString(),
                                locationController.currentPosition.value!.longitude.toString(),
                                locationController.dropPosition.value!.latitude.toString(),
                                locationController.dropPosition.value!.longitude.toString(),
                                locationController.currentAddress.value,
                                locationController.dropAddress.value,
                                acceptRideController.selectedDistance.value,
                                acceptRideController.selectedDuration.value,
                                acceptRideController.selectedFare.value,
                                "cash",
                                "Immediate",
                                acceptRideController.selectedweather.value,
                                acceptRideController.traffic.value,
                                appliedPromo,
                              );

                              print("promociiiiiiiii${promocodeId.savePromocode}");
                              if (orderApisController.orderstatus == true) {
                                CustomNavigation.push(
                                  context,
                                  WaitingRiderScreen(selectedFare:acceptRideController.selectedFare),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: CustomText(
                                      text: orderApisController.orderMessage
                                          .toString(),
                                      textColor: Colors.white,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  //    SizedBox(height: w * .05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
