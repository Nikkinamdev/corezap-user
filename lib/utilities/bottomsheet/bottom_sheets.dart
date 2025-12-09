// import 'package:flutter/material.dart';
// import 'package:indrive/colors/colors_list.dart';
// import 'package:indrive/utils/buttons.dart';
// import 'package:indrive/utils/custom_text.dart';
// import 'package:indrive/utils/location_textfield.dart';

// class BottomSheets {
//home page first bottom sheet search destiny
//   void setYourDestination(BuildContext context) {
//     double w = MediaQuery.of(context).size.width;
//     //  CustomController getxCntroller = Get.put(CustomController());
//     showModalBottomSheet(
//       context: context,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(w * .05)),
//       ),
//       backgroundColor: ColorsList.scaffoldColor,
//       isScrollControlled: true,
//       builder: (context) {
//         return Padding(
//           padding: EdgeInsets.only(
//             bottom: MediaQuery.of(context).viewInsets.bottom,
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start, // Wrap content
//               children: [
//                 SizedBox(height: w * .02),

//                 CustomText(
//                   text: "Add to Favourites",
//                   textColor: ColorsList.textColor,
//                   textFontSize: w * .05,
//                   textFontWeight: FontWeight.bold,
//                 ),

//                 Padding(
//                   padding: EdgeInsets.symmetric(vertical: w * .05),
//                   child: Divider(
//                     thickness: 2,
//                     height: w * .01,
//                     color: ColorsList.bottomSheetDividerColor,
//                     radius: BorderRadius.circular(w * .01),
//                   ),
//                 ),
//                 // Padding(
//                 //   padding: EdgeInsets.symmetric(
//                 //     horizontal: w * .03,
//                 //     // vertical: w * .03,
//                 //   ),
//                 //   // custom textfield with pre and suffix icons
//                 //   child: LocationTextfield(
//                 //     preffixImage: "assets/images/search_icon.png",
//                 //     preffixhorizontalPadding: w * .03,
//                 //     preffixverticalPadding: w * .02,
//                 //     suffixImage: "assets/images/red_pointer.png",
//                 //     hintText: "Where to?",
//                 //     // hintFontSize: w*.05,
//                 //   ),
//                 // ),
//                 // Padding(
//                 //   padding: EdgeInsets.symmetric(
//                 //     horizontal: w * .03,
//                 //     vertical: w * .05,
//                 //   ),
//                 //   //custom button for redirect select and confirm locations;
//                 //   child: Buttons(
//                 //     onTap: () {
//                 // search destination
//                 //   if (getxCntroller.buttonText.value ==
//                 //       "Search destination") {
//                 //     Navigator.push(
//                 //       context,
//                 //       MaterialPageRoute(builder: (context) => PlanYourTrip()),
//                 //     );
//                 //   } else {
//                 //     // move booking screen
//                 //     Navigator.push(
//                 //       context,
//                 //       MaterialPageRoute(
//                 //         builder: (context) => BookingScreen(),
//                 //       ),
//                 //     );
//                 //   }
//                 // },
//                 //     buttonText:
//                 //      CustomText(
//                 //         text: "jhj",
//                 //         textFontWeight: FontWeight.w600,
//                 //         textColor: ColorsList.textBlackColor,
//                 //         textFontSize: w * .045,

//                 //     ),
//                 //   ),
//                 // ),
//                 SizedBox(height: w * .04),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
//==========================================================
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:indrive/apis/order_apis.dart';
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/controllers/favorites_controller.dart';
import 'package:indrive/controllers/gender_controller.dart';
import 'package:indrive/controllers/location_controller.dart';
import 'package:indrive/fragments/home_screen.dart';
import 'package:indrive/screens/home_screens/rental_screens/ride_completed.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_location_container.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_promocode.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/custom_textfields/custom_textfield.dart';
import 'package:indrive/utilities/dashed_divider.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

import '../../apis/address_related.dart';
import '../../apis/favourite_apis.dart';
import '../../apis/promocode_api.dart';
import '../../controllers/ride_accept_controller.dart';
import '../bottomnavbar/custom_bottom_nav_bar.dart';

class BottomSheets {
  Controllers clickButtonController = Get.put(Controllers());
  FavoriteController favoritesController = Get.find<FavoriteController>();
  AddressRelated AddaddressController = Get.put(AddressRelated());
  FavoritesController favoritesDataController = Get.put(FavoritesController());
  LocationController location = Get.find<LocationController>();
  OrderApisController cancelRideController = Get.put(OrderApisController());

  void addToFavoritesLocation(BuildContext context,
      selectedLat,
      selectedLng,
      selectedLandmark,) {
    TextEditingController addressController = TextEditingController();
    // Controllers clickButtonController = Get.find<Controllers>();
    clickButtonController.selectButtonIndex.value = 0;
    addressController.text = favoritesController.favoriteLocation.value;
    double w = MediaQuery
        .of(context)
        .size
        .width;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Stack(
          children: [
            // Main BottomSheet Content
            Container(
              margin: EdgeInsets.only(
                top: w * 0.15,
              ), // leave space for close icon
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(w * 0.04),
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.04,
                vertical: w * 0.05,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "Add to Favourites",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .045,
                    textFontWeight: FontWeight.w500,
                  ),
                  SizedBox(height: w * 0.04),

                  // Selected Location Box
                  CustomLocationContainer(
                    onPressed: () {},
                    preffixImage: "assets/images/greenLocation.png",
                    //  preffixhorizontalPadding: w * .02,
                    // preffixverticalPadding: w * .04,
                    address: addressController,
                  ),
                  SizedBox(height: w * 0.05),
                  CustomText(
                    text: "Save Location Us",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .045,
                    textFontWeight: FontWeight.w400,
                  ),

                  SizedBox(height: w * 0.04),

                  Padding(
                    padding: EdgeInsets.only(right: w * .15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _iconBox(Icons.home, "Home", 1, w),
                        _iconBox(Icons.work, "Work", 2, w),

                        _iconBox(Icons.add, "Add New", 3, w),
                      ],
                    ),
                  ),

                  SizedBox(height: w * 0.06),

                  // Add to Favourites Button
                  // SizedBox(
                  //   width: double.infinity,
                  //   child: ElevatedButton(
                  //     onPressed: () {
                  //       Navigator.pop(context);
                  //     },
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Colors.grey.shade300,
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(w * 0.03),
                  //       ),
                  //       padding: EdgeInsets.symmetric(vertical: w * 0.04),
                  //     ),
                  //     child: Text(
                  //       "Add to Favourites",
                  //       style: TextStyle(
                  //         fontSize: w * 0.045,
                  //         fontWeight: FontWeight.w600,
                  //         color: Colors.black,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Obx(
                        () =>
                        AppButtons.solid(
                          isLoading: AddaddressController.loading.value,
                          context: context,
                          width: w,
                          //  isLoading: authController.loading.value,
                          text: "Add to Favourites",
                          onClicked: () async {
                            print(
                              "    clickButtonController.selectButtonIndex.value.toString()${clickButtonController
                                  .selectButtonIndex.value.toString()}",
                            );
                            String? label;
                            if (clickButtonController
                                .selectButtonIndex
                                .value
                                .toString() ==
                                "1") {
                              label = "Home";
                            } else if (clickButtonController
                                .selectButtonIndex
                                .value
                                .toString() ==
                                "2") {
                              label = "Work";
                            }
                            await AddaddressController.addAddressApi(
                              label,
                              addressController.text,
                              [selectedLat, selectedLng],
                              "selectedLandmark",
                            );
                            favoritesDataController.getfavourites();
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CustomBottomNavBar(),
                              ),
                                  (route) => false,
                            );
                          },
                          textColor:
                          clickButtonController
                              .selectButtonIndex
                              .value >
                              0
                              ? ColorsList.mainButtonTextColor
                              : ColorsList.subtitleTextColor,
                          backgroundColor:
                          clickButtonController
                              .selectButtonIndex
                              .value >
                              0
                              ? ColorsList.mainButtonColor
                              : ColorsList.smallCardColor,
                        )
                            .animate()
                            .fade(duration: 1000.ms, curve: Curves.easeInOut)
                            .scale(
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1, 1),
                        ),
                  ),
                ],
              ),
            ),

            // Close Icon on top-right
            Positioned(
              right: 05,
              // bottom: 30,
              top: 33,
              child: GestureDetector(
                onTap: () {
                  clickButtonController.selectButtonIndex.value = 0;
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
                  child: Icon(
                    Icons.clear,
                    size: w * .034,
                    color: AppColors.black,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // home + work + add new = buttons
  Widget _iconBox(IconData icon, String label, int index, double w) {
    return Obx(
          () =>
          GestureDetector(
            onTap: () {
              clickButtonController.selectButtonIndex.value = index;
              // navigate
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: w * .03, vertical: w * .02),
              decoration: BoxDecoration(
                color: clickButtonController.selectButtonIndex.value == index
                    ? ColorsList.titleTextColor
                    : ColorsList.smallCardColor,
                borderRadius: BorderRadius.circular(w * 0.1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    icon,
                    size: w * 0.045,
                    color: clickButtonController.selectButtonIndex.value ==
                        index
                        ? ColorsList.mainButtonTextColor
                        : ColorsList.iconGreyColor,
                  ),
                  SizedBox(width: w * .01),
                  CustomText(
                    text: label,
                    textColor:
                    clickButtonController.selectButtonIndex.value == index
                        ? ColorsList.mainButtonTextColor
                        : ColorsList.subtitleTextColor,
                    textFontSize: w * .035,
                    textFontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
          ),
    );
  }

  void vouchers(BuildContext context) {
    PromoCodeApi promoController = Get.put(PromoCodeApi());
    promoController.getPromocodes();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        double w = MediaQuery
            .of(context)
            .size
            .width;

        // Initialize appliedList if not already
        if (promoController.promoList.isNotEmpty &&
            promoController.appliedList.length !=
                promoController.promoList.length) {
          promoController.appliedList.value = List.generate(
            promoController.promoList.length,
                (index) {
              return promoController.savePromocode.value ==
                  promoController.promoList[index]["_id"];
            },
          );
        }

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery
                .of(context)
                .viewInsets
                .bottom,
          ),
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: w * 0.15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(w * 0.04),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.04,
                  vertical: w * 0.05,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    /// TITLE
                    Row(
                      children: [
                        CustomText(
                          text: "Promo Codes",
                          textColor: ColorsList.titleTextColor,
                          textFontSize: w * .045,
                          textFontWeight: FontWeight.w600,
                        ),
                        Spacer(),
                      ],
                    ),
                    SizedBox(height: w * 0.04),

                    /// INPUT FIELD
                    Row(
                      children: [
                        CustomTextfield(
                          hintText: "Enter Code",
                          keyboardType: TextInputType.visiblePassword,
                          width: w * .75,
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: w * .03),
                          child: CustomText(
                            text: "APPLY",
                            textColor: ColorsList.subtitleTextColor,
                            textFontSize: w * .04,
                            textFontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: w * 0.05),

                    /// PROMO LIST
                    Obx(() {
                      if (promoController.loading.value) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (promoController.promoList.isEmpty) {
                        return Column(
                          children: [
                            CustomImages.images(
                              "assets/images/vouchersImage.png",
                              w * .38,
                              w * .38,
                            ),
                            SizedBox(height: w * .01),
                            CustomText(
                              text: "Uh oh!",
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .05,
                              textFontWeight: FontWeight.w500,
                            ),
                            CustomText(
                              text: "No coupons available currently.",
                              textColor: ColorsList.subtitleTextColor,
                              textFontSize: w * .04,
                            ),
                          ],
                        );
                      }

                      return SizedBox(
                        height: w * 1.1,
                        child: ListView.builder(
                          itemCount: promoController.promoList.length,
                          itemBuilder: (context, index) {
                            var promo = promoController.promoList[index];

                            return Obx(() {
                              bool isApplied =
                              promoController.appliedList.length > index
                                  ? promoController.appliedList[index]
                                  : false;

                              return Padding(
                                padding: EdgeInsets.only(bottom: w * 0.03),
                                child: CustomPromoCodeCard(
                                  title: promo["code"] ?? "",
                                  subtitle: promo["description"] ?? "",
                                  cashbackText:
                                  "Get ₹${promo["flatDiscountAmount"] ??
                                      0} off (Min ₹${promo["minAmount"] ?? 0})",
                                  buttonText: isApplied ? "Applied" : "Apply",
                                  onTap: () {
                                    // Reset all others
                                    for (
                                    int i = 0;
                                    i < promoController.appliedList.length;
                                    i++
                                    ) {
                                      promoController.appliedList[i] = false;
                                    }

                                    // Apply current one
                                    promoController.appliedList[index] =
                                    !isApplied;
                                    promoController.savePromocode.value =
                                    promoController.appliedList[index]
                                        ? promo["_id"]
                                        : "";
                                    promoController.discountAmount.value =
                                    promoController.appliedList[index]
                                        ? promo["flatDiscountAmount"].toString()
                                        : "";
                                  },
                                ),
                              );
                            });
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),

              /// CLOSE BUTTON
              Positioned(
                right: 10,
                top: 20,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4),
                      ],
                    ),
                    padding: EdgeInsets.all(w * .02),
                    child: Icon(
                      Icons.clear,
                      size: w * .04,
                      color: ColorsList.titleTextColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  //Column(
  //                       crossAxisAlignment: CrossAxisAlignment.center,
  //                       children: [
  //                         CustomImages.images(
  //                           "assets/images/vouchersImage.png",
  //                           w * .38,
  //                           w * .38,
  //                         ),
  //                         SizedBox(height: w * .01),
  //                         CustomText(
  //                           text: "Uh oh!",
  //                           textColor: ColorsList.titleTextColor,
  //                           textFontSize: w * .05,
  //                           textFontWeight: FontWeight.w500,
  //                         ),
  //                         CustomText(
  //                           text: "No coupons available Currently.",
  //                           textColor: ColorsList.subtitleTextColor,
  //                           textFontSize: w * .04,
  //                           textFontWeight: FontWeight.w400,
  //                         ),
  //                       ],
  //                     ),
  //? trip details and option to cancel ride==========================================================

  void tripDetails(BuildContext context, {required totalfare}) {
    TextEditingController addressController = TextEditingController();
    // Controllers clickButtonController = Get.find<Controllers>();

    clickButtonController.selectButtonIndex.value = 0;
    addressController.text =
    "C95F+J2M, Manikonda Jagir, Hyderabad, Telangana 500089";
    double w = MediaQuery
        .of(context)
        .size
        .width;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Stack(
          children: [
            // Main BottomSheet Content
            Container(
              margin: EdgeInsets.only(
                top: w * 0.15,
              ), // leave space for close icon
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(w * 0.04),
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.04,
                vertical: w * 0.05,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomImages.images(
                        "assets/images/bikeImage.png",
                        w * .1,
                        w * .1,
                      ),
                      SizedBox(width: w * .01),
                      CustomText(
                        text: "Bike",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .038,
                        textFontWeight: FontWeight.w500,
                      ),
                    ],
                  ),

                  Divider(),

                  // Selected Location Box
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: w * .02),
                    child: Row(
                      children: [
                        CustomText(
                          text: "Total fare",
                          textColor: ColorsList.titleTextColor,
                          textFontSize: w * .038,
                          textFontWeight: FontWeight.w400,
                        ),
                        Spacer(),
                        CustomText(
                          text: "₹${totalfare}",
                          textColor: ColorsList.titleTextColor,
                          textFontSize: w * .04,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: w * .02),
                  // dash divider custom============
                  DashedDivider(color: ColorsList.dividerDefaultColor),
                  SizedBox(height: w * .04),
                  CustomText(
                    text: "Location Details",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .038,
                    textFontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: w * 0.04),
                  SizedBox(
                    width: w * 1.0,
                    //  color: Colors.red,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImages.images(
                          "assets/images/greenLocation.png",
                          w * .04,
                          w * .04,
                        ),
                        SizedBox(width: w * .015),
                        SizedBox(
                          width: w * .75,
                          //  color: Colors.amber,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: location.currentAddress.value ?? "",

                                textColor: ColorsList.titleTextColor,
                                textFontSize: w * .032,
                                textFontWeight: FontWeight.w400,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              // CustomText(
                              //   text:
                              //       "Ashok Chakravarti Rd, kandivali, Ashok nagar, Mumbai 400101",
                              //   textColor: ColorsList.subtitleTextColor,
                              //   textFontSize: w * .0225,
                              //   textFontWeight: FontWeight.w400,
                              //   maxLines: 1,
                              //   overflow: TextOverflow.ellipsis,
                              // ),
                            ],
                          ),
                        ),
                        Spacer(),
                        CustomImages.images(
                          "assets/icons/editIcon.png",
                          w * .05,
                          w * .05,
                        ),
                      ],
                    ),
                  ),
                  //=======================
                  SizedBox(height: w * 0.05),
                  SizedBox(
                    width: w * 1.0,
                    //  color: Colors.red,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImages.images(
                          "assets/images/redLocation.png",
                          w * .04,
                          w * .04,
                        ),
                        SizedBox(width: w * .015),
                        SizedBox(
                          width: w * .75,
                          //  color: Colors.amber,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: location.dropAddress.value ?? " ",
                                textColor: ColorsList.titleTextColor,
                                textFontSize: w * .032,
                                textFontWeight: FontWeight.w400,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              // CustomText(
                              //   text:
                              //       "Ashok Chakravarti Rd, kandivali, Ashok nagar, Mumbai 400101",
                              //   textColor: ColorsList.subtitleTextColor,
                              //   textFontSize: w * .0225,
                              //   textFontWeight: FontWeight.w400,
                              //   maxLines: 1,
                              //   overflow: TextOverflow.ellipsis,
                              // ),
                            ],
                          ),
                        ),
                        Spacer(),
                        CustomImages.images(
                          "assets/icons/editIcon.png",
                          w * .05,
                          w * .05,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: w * .05),
                  // Buttons(
                  //   buttonHeight: w * .1,
                  //   borderColor: ColorsList.mainAppColor,
                  //   buttonColor: ColorsList.scaffoldColor,
                  //   borderRadius: w * .1,
                  //   onTap: () {
                  //     clickButtonController.cancelRideReasonIndex.value = -1;
                  //     // cancel ride bttonsheet
                  //     cancelRide(context);
                  //   },
                  //   buttonText: CustomText(
                  //     text: "Cancel Ride",
                  //     textColor: ColorsList.mainAppColor,
                  //     textFontSize: w * .042,
                  //     textFontWeight: FontWeight.w400,
                  //     // maxLines: 1,
                  //     // overflow: TextOverflow.ellipsis,
                  //   ),
                  // ),
                  AppButtons.outlined(
                    context: context,
                    isFullWidth: true,
                    text: "Cancel Ride",
                    onClicked: () {
                      clickButtonController.cancelRideReasonIndex.value = -1;
                      cancelRide(context);

                    },
                    radius: w * .06,
                    height: w * .12,
                  ),
                ],
              ),
            ),
            //==============

            // Close Icon on top-right
            Positioned(
              left: 05,
              // bottom: 30,
              top: 24,
              child: GestureDetector(
                onTap: () {
                  clickButtonController.selectButtonIndex.value = 0;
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
                    w * .05,
                    w * .05,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  //?  cancel ride ==========================================================

  void cancelRide(BuildContext context) {
    Controllers cancelRideController = Get.find<Controllers>();
    OrderApisController orderApisController = Get.find<OrderApisController>();

    List iconList = [
      "assets/icons/clockIcon.png",
      "assets/icons/mapIcon.png",
      "assets/icons/changeIcon.png",
      "assets/icons/cancelIcon.png",
      "assets/icons/clockIcon.png",
      "assets/icons/cancelEditIcon.png",
    ];

    List cancelReasonList = [
      "Driver taking too long",
      "Driver not moving towards pickup",
      "Changed my mind",
      "Booked by mistake",
      "Driver asked to cancel",
      "Other",
    ];

    double w = MediaQuery.of(context).size.width;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Stack(
          children: [
            /// Main Bottom Sheet Container
            Container(
              margin: EdgeInsets.only(top: w * 0.15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(w * 0.04)),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.04,
                vertical: w * 0.05,
              ),

              /// Make scrollable
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Why Do You Want To Cancel?",
                      textColor: ColorsList.titleTextColor,
                      textFontSize: w * .042,
                      textFontWeight: FontWeight.w500,
                    ),

                    SizedBox(height: w * .02),

                    /// Reason List
                    Column(
                      children: List.generate(6, (index) {
                        return Obx(() {
                          bool isSelected = cancelRideController.cancelRideReasonIndex.value == index;

                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: w * .01),
                            child: GestureDetector(
                              onTap: () {
                                cancelRideController.cancelRideReasonIndex.value = index;
                              },
                              child: Container(
                                height: w * .12,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: ColorsList.dividerDefaultColor),
                                  color: isSelected
                                      ? ColorsList.mainAppColor
                                      : ColorsList.scaffoldColor,
                                ),
                                child: Row(
                                  children: [
                                    CustomImages.images(
                                      iconList[index],
                                      w * .045,
                                      w * .045,
                                      color: isSelected
                                          ? ColorsList.mainButtonTextColor
                                          : null,
                                    ),
                                    SizedBox(width: w * .015),
                                    CustomText(
                                      text: cancelReasonList[index],
                                      textColor: isSelected
                                          ? ColorsList.mainButtonTextColor
                                          : ColorsList.titleTextColor,
                                      textFontSize: w * .04,
                                      textFontWeight: FontWeight.w400,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ).animate().fade(duration: 800.ms).scale(
                            begin: const Offset(0.95, 0.95),
                            end: const Offset(1, 1),
                          );
                        });
                      }),
                    ),

                    SizedBox(height: w * .04),

                    /// Cancel Ride Button
                    Obx(() {
                      bool canClick = cancelRideController.cancelRideReasonIndex.value >= 0;

                      return AppButtons.outlined(
                        context: context,
                        isFullWidth: true,
                        text: "Cancel Ride",
                        onClicked: () async {
                          if (!canClick) return;
                          print("cancelstauuuuuuuuuu${orderApisController.cancelRideStatus }");
                          await orderApisController.cancelRide(
                            cancelRideController.cancelRideReasonIndex.value.toString(),
                            SessionManager.getOrderId(),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(orderApisController.orderMessage.toString())),
                          );
print("cancelstauuuuuuuuuu${orderApisController.cancelRideStatus }");
                          if (orderApisController.cancelRideStatus == true) {
                            CustomNavigator.push(
                              context,
                              CustomBottomNavBar(),
                              transition: TransitionType.slideRight,
                            );
                          }
                        },
                        radius: w * .06,
                        height: w * .12,
                        backgroundColor: canClick
                            ? ColorsList.mainButtonColor
                            : ColorsList.scaffoldColor,
                        textColor: canClick
                            ? ColorsList.mainButtonTextColor
                            : ColorsList.mainAppColor,
                      ).animate().fade(duration: 800.ms).scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1),
                      );
                    }),
                  ],
                ),
              ),
            ),

            /// Close Button (Top Right)
            Positioned(
              right: 5,
              top: 25,
              child: GestureDetector(
                onTap: () {
                  clickButtonController.selectButtonIndex.value = 0;
                  Navigator.pop(context);
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                  ),
                  padding: EdgeInsets.all(w * .015),
                  child: Icon(Icons.close, size: w * .04),
                ),
              ),
            ),
          ],
        );
      },
    );
  }


  //? safety ==========================================================
  void safetyBottomSheet(BuildContext context) {
    // Controllers clickButtonController = Get.find<Controllers>();
    clickButtonController.selectButtonIndex.value = 0;
    String imagePath = "";
    double w = MediaQuery
        .of(context)
        .size
        .width;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Stack(
          children: [
            // Main BottomSheet Content
            Container(
              margin: EdgeInsets.only(
                top: w * 0.15,
              ), // leave space for close icon
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(w * 0.04),
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.04,
                vertical: w * 0.05,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomImages.images(
                        "assets/icons/newSafetyIcon.png",
                        w * .05,
                        w * .05,
                      ),
                      SizedBox(width: w * .01),
                      CustomText(
                        text: "Safety",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .045,
                        textFontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  SizedBox(height: w * .02),
                  DashedDivider(color: ColorsList.textfieldBorderColorSe),
                  SizedBox(height: w * .05),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomImages.images(
                        "assets/icons/emergencyCallIcon.png",
                        w * .05,
                        w * .05,
                      ),
                      SizedBox(width: w * .02),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Call 112",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .035,
                            textFontWeight: FontWeight.w400,
                          ),
                          CustomText(
                            text: "24/7 Police helpline.",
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
                        size: w * 0.04,
                      ),
                    ],
                  ),

                  SizedBox(height: w * 0.05),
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
                          size: w * .035,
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
                            text:
                            "Add your 5 contact number to stay connected.",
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
                        size: w * 0.035,
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: w * .04),
                    child: Divider(color: ColorsList.textfieldBorderColorSe),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: w * .02),
                            child: CircleAvatar(
                              radius: w * .04,
                              backgroundColor: ColorsList.addBackgroundColor,
                              backgroundImage:
                              imagePath != null && imagePath.isNotEmpty
                                  ? AssetImage(
                                imagePath,
                              ) //  NetworkImage(imageUrl)
                                  : null,
                              child: (imagePath == null || imagePath.isEmpty)
                                  ? Icon(
                                Icons.person,
                                size: w * .05,
                                color: ColorsList.mainAppColor,
                              )
                                  : null,
                            ),
                          ),
                          CustomText(
                            text: "Name",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .03,
                            textFontWeight: FontWeight.w400,
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),

            //? back button
            Positioned(
              left: 05,
              // bottom: 30,
              bottom: w * .73,
              child: GestureDetector(
                onTap: () {
                  //    clickButtonController.selectButtonIndex.value = 0;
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
                    w * .05,
                    w * .05,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  //? share live location----------------------------
  void shareLiveLocationBottomSheet(BuildContext context) {
    // Controllers clickButtonController = Get.find<Controllers>();
    clickButtonController.selectButtonIndex.value = 0;
    double w = MediaQuery
        .of(context)
        .size
        .width;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Stack(
          children: [
            Container(
              margin: EdgeInsets.only(top: w * 0.15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(w * 0.04),
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.03,
                vertical: w * 0.05,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomImages.images(
                        "assets/icons/liveLocationIcon.png",
                        w * .06,
                        w * .06,
                      ),
                      SizedBox(width: w * .02),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "Share live location",
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .04,
                            textFontWeight: FontWeight.w500,
                          ),
                          CustomText(
                            text:
                            "Share your live ride location for safety & peace of mind.",
                            textColor: ColorsList.subtitleTextColor,
                            textFontSize: w * .026,
                            textFontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: ColorsList.subtitleTextColor,
                        size: w * 0.035,
                      ),
                    ],
                  ),
                  SizedBox(height: w * .02),
                  Buttons(
                    buttonWidth: w * .3,
                    buttonHeight: w * .07,
                    borderRadius: w * .05,
                    buttonColor: Color.fromRGBO(31, 135, 254, 1),
                    //   borderColor: ColorsList.mainBlurLightColor,
                    onTap: () {
                      //  BottomSheets().shareLiveLocationBottomSheet(context);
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
                            size: w * .035,
                            color: ColorsList.scaffoldColor,
                          ),
                          SizedBox(width: w * .01),
                          CustomText(
                            text: "Share via link", // 1,2,3,4
                            textColor: ColorsList.scaffoldColor,
                            textFontSize: w * .03,
                            textFontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            //? back button
            Positioned(
              left: 05,
              // bottom: 30,
              bottom: w * .29,
              child: GestureDetector(
                onTap: () {
                  //    clickButtonController.selectButtonIndex.value = 0;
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
                    w * .05,
                    w * .05,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  //? select gender---------
  static void selectGenderBottomSheet(BuildContext context) {
    final genderController = Get.find<GenderController>();
    final List<String> genderList = ["Male", "Female", "Other"];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Obx(
              () =>
              ListView.separated(
                shrinkWrap: true,
                itemCount: genderList.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (context, index) {
                  final gender = genderList[index];
                  return ListTile(
                    title: Text(gender),
                    trailing: genderController.selectedGender.value == gender
                        ? const Icon(Icons.check, color: Colors.blue)
                        : null,
                    onTap: () {
                      genderController.setGender(gender);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
        );
      },
    );
  }
}
