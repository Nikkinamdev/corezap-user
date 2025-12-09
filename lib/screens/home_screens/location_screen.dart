// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:indrive/colors/colors_list.dart';
// import 'package:indrive/screens/home_screens/rental_screens/go_rentals.dart';
// import 'package:indrive/utilities/buttons.dart';
// import 'package:indrive/utilities/custom_images.dart';
// import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
// import 'package:indrive/utilities/with_animations/custom_font.dart';
// import 'package:indrive/utilities/custom_textfields/location_input_textfield.dart';

// class LocationScreen extends StatefulWidget {
//   const LocationScreen({super.key});

//   @override
//   State<LocationScreen> createState() => _LocationScreenState();
// }

// class _LocationScreenState extends State<LocationScreen> {
//   late GoogleMapController mapController;
//   final CameraPosition _initialPosition = const CameraPosition(
//     target: LatLng(23.2599, 77.4126), // Example: Bhopal
//     zoom: 14,
//   );
//   @override
//   Widget build(BuildContext context) {
//     double w = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: ColorsList.scaffoldColor,
//       appBar: AppBar(
//         backgroundColor: ColorsList.scaffoldColor,
//         automaticallyImplyLeading: false,
//         titleSpacing: w * .03,
//         title: Row(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 CustomNavigation.pop(context);
//               },
//               child: CustomImages.images(
//                 "assets/icons/arrowNewLeft.png",
//                 w * .07,
//                 w * .07,
//               ),
//             ),
//             SizedBox(width: w * .02),
//             AppFonts.textPoppins(
//               context,
//               "Location",
//               w * .055,
//               FontWeight.w500,
//               ColorsList.titleTextColor,
//               TextAlign.start,
//               TextOverflow.visible,
//             ),
//           ],
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: w * .03),
//             child: Column(
//               children: [
//                 //custom app bar==================
//                 SizedBox(height: w * .02),
//                 LocationInputTextfield(
//                   onPressed: () {},
//                   preffixImage: "assets/images/greenLocation.png",
//                   //  preffixhorizontalPadding: w * .02,
//                   // preffixverticalPadding: w * .04,
//                   hintText: "Your Current Location",
//                 ),
//                 SizedBox(height: w * .02),
//                 LocationInputTextfield(
//                   onPressed: () {},
//                   preffixImage: "assets/images/redLocation.png",
//                   //  preffixhorizontalPadding: w * .02,
//                   // preffixverticalPadding: w * .04,
//                   hintText: "Drop location",
//                 ),
//                 SizedBox(height: w * .02),
//               ],
//             ),
//           ),
//           //  if (MediaQuery.of(context).viewInsets.bottom == 0) ...[
//           Expanded(
//             child: GoogleMap(
//               initialCameraPosition: _initialPosition,
//               mapType: MapType.normal, // normal, satellite, hybrid, terrain
//               myLocationEnabled: true, // user location show
//               myLocationButtonEnabled: true, // location button
//               zoomControlsEnabled: false,
//               onMapCreated: (GoogleMapController controller) {
//                 mapController = controller;
//               },
//             ),
//           ),

//           Padding(
//             padding: EdgeInsets.symmetric(
//               vertical: w * .04,
//               horizontal: w * .03,
//             ),
//             child: Buttons(
//               onTap: () {
//                 //? select cab----------------
//                 CustomNavigation.push(context, GoRentals());
//               },
//               buttonText: AppFonts.textPoppins(
//                 context,
//                 "Confirm Location",
//                 w * .05,
//                 FontWeight.w500,
//                 ColorsList.mainButtonTextColor,
//                 TextAlign.center,
//                 TextOverflow.visible,
//               ),
//             ),
//           ),
//           //  ],
//         ],
//       ),
//     );
//   }
// }
//new
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/address_related.dart';
import 'package:indrive/apis/api_keys.dart';

import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/controllers/favorites_controller.dart';
import 'package:indrive/controllers/location_controller.dart';
import 'package:indrive/screens/home_screens/rental_screens/go_rentals.dart';
import 'package:indrive/utilities/bottomsheet/bottom_sheets.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/custom_textfields/location_input_textfield.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

import '../../apis/ride_apis.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/address_related.dart';
import 'package:indrive/apis/api_keys.dart';

import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/controllers/favorites_controller.dart';
import 'package:indrive/controllers/location_controller.dart';
import 'package:indrive/screens/home_screens/rental_screens/go_rentals.dart';
import 'package:indrive/utilities/bottomsheet/bottom_sheets.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/custom_textfields/location_input_textfield.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

import '../../apis/ride_apis.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  FavoriteController favController = Get.put(FavoriteController());

  // AddressRelated addressRelated = Get.find<AddressRelated>();
  LocationController locationController = Get.find<LocationController>();
  TextEditingController dropController = TextEditingController();
  List<dynamic> placePredictions = [];
  late GoogleMapController mapController;

  //drop marker
  RidesApiController getvehicleController = Get.put(RidesApiController());
  Marker? dropMarker;

  // polylines
  Polyline? routePolyline;

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(23.2599, 77.4126), // Bhopal
    zoom: 14,
  );

  final TextEditingController pickupController = TextEditingController();

  List pickupPredictions = [];

  Future<void> _onPickupLocationChanged(String input) async {
    if (input.isEmpty) {
      setState(() => pickupPredictions = []);
      return;
    }

    final url =
        'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=${ApiKeys.googleMapApiKey}&components=country:in';

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        pickupPredictions = data['predictions'];
      });
    }
  }

  // fetch Google Place Suggestions
  Future<void> fetchPlaceSuggestions(String input) async {
    if (input.isEmpty) {
      setState(() {
        placePredictions.clear();
      });
      return;
    }

    final String apiKey = ApiKeys.googleMapApiKey;
    final String url =
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$apiKey&components=country:in";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        placePredictions = data['predictions'];
      });
    } else {
      print("Error fetching suggestions: ${response.reasonPhrase}");
    }
  }

  // drop handler
  Future<void> showDropLocationOnMap(String placeId) async {
    final String apiKey = ApiKeys.googleMapApiKey;

    // 1. Get Place Details (Lat/Lng)
    final String url =
        "https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final location = data["result"]["geometry"]["location"];
      final double lat = location["lat"];
      final double lng = location["lng"];

      LatLng dropLatLng = LatLng(lat, lng);
      locationController.dropPosition.value = dropLatLng; // LatLng save
      locationController.dropAddress.value =
          dropController.text; // Full address save
      print("Drop Location: ${locationController.dropPosition.value}");
      print("Coordinates: ${dropLatLng?.latitude}, ${dropLatLng?.longitude}");
      // 2. Marker Add
      setState(() {
        dropMarker = Marker(
          markerId: const MarkerId("dropLocation"),
          position: dropLatLng,
          infoWindow: const InfoWindow(title: "Drop Location"),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        );
      });

      // 3. Camera Move
      mapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: dropLatLng, zoom: 15),
        ),
      );

      // ======= add these lines (paste exactly) =======
      final LatLng? pickup = await _getPickupLatLng();
      if (pickup != null) {
        await drawPolyline(pickup, dropLatLng);
      }
    }
  }

  // polyline function
  List<LatLng> decodeEncodedPolyline(String encoded) {
    List<LatLng> poly = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int shift = 0;
      int result = 0;
      int b;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0) ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0) ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      final double latitude = lat / 1e5;
      final double longitude = lng / 1e5;
      poly.add(LatLng(latitude, longitude));
    }
    return poly;
  }

  Future<LatLng?> _getPickupLatLng() async {
    // Correct way for GetX Rx variables
    if (locationController.currentPosition.value != null) {
      final position = locationController.currentPosition.value!;
      return LatLng(position.latitude, position.longitude);
    }

    // Agar current location nahi mila to map ka center use karo
    if (mapController != null) {
      try {
        final bounds = await mapController.getVisibleRegion();
        return LatLng(
          (bounds.southwest.latitude + bounds.northeast.latitude) / 2,
          (bounds.southwest.longitude + bounds.northeast.longitude) / 2,
        );
      } catch (e) {
        print("Map center error: $e");
      }
    }

    // Default fallback
    return const LatLng(23.2599, 77.4126);
  }

  Future<void> drawPolyline(LatLng pickup, LatLng drop) async {
    try {
      final String apiKey = ApiKeys.googleMapApiKey;

      final String url =
          "https://maps.googleapis.com/maps/api/directions/json?origin=${pickup.latitude},${pickup.longitude}&destination=${drop.latitude},${drop.longitude}&key=$apiKey";

      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) return;

      final data = jsonDecode(response.body);
      if (data["routes"] == null || data["routes"].isEmpty) return;

      final String encoded = data["routes"][0]["overview_polyline"]["points"];
      if (encoded == null || encoded.isEmpty) return;

      // decode without package
      List<LatLng> coords = decodeEncodedPolyline(encoded);

      setState(() {
        routePolyline = Polyline(
          polylineId: const PolylineId("route"),
          points: coords,
          width: 6,
          // ← 5 se 6 karo
          color: Colors.blueAccent,
          // ← zyada bright color
          patterns: [],
          // solid line
          jointType: JointType.round,
          startCap: Cap.roundCap,
          endCap: Cap.roundCap,
          zIndex: 5,
        );
      });
    } catch (e) {
      print("drawPolyline error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        titleSpacing: w * .03,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => CustomNavigation.pop(context),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.black,
                size: w * .06,
              ),
            ),
            SizedBox(width: w * .02),
            CustomText(
              text: "Location",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .055,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: w * .02),

              ///  Current Location Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * .03),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(w * 0.035),
                            child: Image.asset(
                              "assets/images/greenLocation.png",
                              height: w * 0.05,
                              width: w * 0.05,
                            ),
                          ),
                          // Expanded(
                          //   child: TextField(
                          //     controller: pickupController,
                          //     onChanged: (value) =>
                          //         _onPickupLocationChanged(value),
                          //     decoration: InputDecoration(
                          //       hintText: "Your current location",
                          //       border: InputBorder.none,
                          //       hintStyle: TextStyle(
                          //         color: Colors.grey.shade500,
                          //         fontSize: w * 0.045,
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          Expanded(
                            child: Obx(() {
                              // Agar current location value empty nahi hai, to TextField me set karo
                              if (locationController
                                      .currentAddress
                                      .value
                                      .isNotEmpty &&
                                  pickupController.text !=
                                      locationController.currentAddress.value) {
                                pickupController.text =
                                    locationController.currentAddress.value;
                              }

                              return TextField(
                                controller: pickupController,
                                onChanged: (value) =>
                                    _onPickupLocationChanged(value),
                                decoration: InputDecoration(
                                  hintText: "Your current location",
                                  border: InputBorder.none,
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: w * 0.045,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),

                    /// Pickup suggestions (same UI as drop)
                    if (pickupPredictions.isNotEmpty)
                      Container(
                        margin: EdgeInsets.only(top: w * .02),
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.25,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: pickupPredictions.length,
                          itemBuilder: (context, index) {
                            final place = pickupPredictions[index];
                            final mainText =
                                place['structured_formatting']?['main_text'] ??
                                '';
                            final secondaryText =
                                place['structured_formatting']?['secondary_text'] ??
                                '';

                            return InkWell(
                              onTap: () {
                                pickupController.text = place['description'];
                                pickupPredictions.clear();
                                setState(() {});
                                FocusScope.of(context).unfocus();
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: w * 0.03,
                                  horizontal: w * 0.04,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.history,
                                      color: AppColors.mediumGray,
                                      size: w * .06,
                                    ),
                                    SizedBox(width: w * 0.04),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          AppFonts.textPoppins(
                                            context,
                                            mainText,
                                            w * .04,
                                            FontWeight.w600,
                                            AppColors.black,
                                            TextAlign.center,
                                            TextOverflow.visible,
                                          ),
                                          SizedBox(height: w * 0.01),
                                          AppFonts.textPoppins(
                                            context,
                                            secondaryText,
                                            w * .03,
                                            FontWeight.w400,
                                            AppColors.mediumGray,
                                            TextAlign.center,
                                            TextOverflow.visible,
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Icon(
                                    //   Icons.favorite_border,
                                    //   color: Colors.grey,
                                    //   size: w * .05,
                                    // ),
                                    Obx(() {
                                      bool isFav = favController
                                          .isLocationFavorite(mainText);
                                      return GestureDetector(
                                        onTap: () {
                                          favController.togglePickupFavorite(
                                            mainText,
                                          );
                                          print(
                                            "latitudecall${locationController.dropPosition.value?.latitude}",
                                          );
                                          BottomSheets().addToFavoritesLocation(
                                            context,
                                            locationController
                                                .dropPosition
                                                .value
                                                ?.latitude,
                                            locationController
                                                .dropPosition
                                                .value
                                                ?.latitude,
                                            "selectedLandmark",
                                          );
                                        },
                                        child: Icon(
                                          isFav
                                              ? Icons.favorite
                                              : Icons.favorite_border,
                                          color: isFav
                                              ? Colors.red
                                              : Colors.grey,
                                          size: 22,
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),

              SizedBox(height: w * .02),

              ///  Drop Location Field
              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * .03),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(w * 0.035),
                        child: Image.asset(
                          "assets/images/redLocation.png",
                          height: w * 0.05,
                          width: w * 0.05,
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: dropController,
                          onChanged: (value) => fetchPlaceSuggestions(value),
                          decoration: InputDecoration(
                            hintText: "Drop location",
                            border: InputBorder.none,
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: w * 0.045,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// Drop Location Suggestions
              if (placePredictions.isNotEmpty)
                Container(
                  margin: EdgeInsets.only(top: w * .02),
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.25,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: placePredictions.length,
                    itemBuilder: (context, index) {
                      final place = placePredictions[index];
                      final mainText =
                          place['structured_formatting']?['main_text'] ?? '';
                      final secondaryText =
                          place['structured_formatting']?['secondary_text'] ??
                          '';

                      return InkWell(
                        onTap: () async {
                          dropController.text = place['description'];
                          setState(() => placePredictions.clear());
                          FocusScope.of(context).unfocus();

                          // add adddress api ----/..
                          await showDropLocationOnMap(place['place_id']);
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: w * 0.03,
                            horizontal: w * 0.04,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.history,
                                color: AppColors.mediumGray,
                                size: w * .06,
                              ),
                              SizedBox(width: w * 0.04),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppFonts.textPoppins(
                                      context,
                                      mainText,
                                      w * .04,
                                      FontWeight.w600,
                                      AppColors.black,
                                      TextAlign.center,
                                      TextOverflow.visible,
                                    ),
                                    SizedBox(height: w * 0.01),
                                    AppFonts.textPoppins(
                                      context,
                                      secondaryText,
                                      w * .03,
                                      FontWeight.w400,
                                      AppColors.mediumGray,
                                      TextAlign.center,
                                      TextOverflow.visible,
                                    ),
                                  ],
                                ),
                              ),

                              // Favourite icon (just for UI now)
                              // GestureDetector(
                              //   onTap: () {
                              //     // TODO: You can handle "add to favourites" logic here
                              //     print("Added to favourites: $mainText");
                              //   },
                              //   child: const Icon(
                              //     Icons.favorite_border,
                              //     color: Colors.grey,
                              //     size: 22,
                              //   ),
                              // ),
                              Obx(() {
                                bool isFav = favController.isLocationFavorite(
                                  mainText,
                                );
                                return GestureDetector(
                                  onTap: () {
                                    showDropLocationOnMap(place['place_id']);
                                    print(
                                      "latitudecall${locationController.dropPosition.value?.latitude}",
                                    );
                                    favController.toggleDropFavorite(mainText);
                                    BottomSheets()..addToFavoritesLocation(
                                      context,
                                      locationController
                                          .dropPosition
                                          .value
                                          ?.latitude,
                                      locationController
                                          .dropPosition
                                          .value
                                          ?.latitude,
                                      "selectedLandmark",
                                    );
                                  },
                                  child: Icon(
                                    isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFav ? Colors.red : Colors.grey,
                                    size: 22,
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

              SizedBox(height: w * 0.04),

              //  Map
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: w * 1.2,
                  child: GoogleMap(
                    initialCameraPosition: _initialPosition,
                    mapType: MapType.normal,
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                    zoomControlsEnabled: false,
                    markers: Set<Marker>.from(
                      dropMarker != null ? [dropMarker!] : [],
                    ),
                    polylines: Set<Polyline>.from(
                      routePolyline != null ? [routePolyline!] : [],
                    ),
                    onMapCreated: (GoogleMapController controller) {
                      mapController = controller;
                    },
                  ),
                ),
              ),

              SizedBox(height: w * 0.05),

              // Confirm Button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: w * .03),
                child:
                    AppButtons.solid(
                          context: context,
                          text: "Confirm Location",
                          isFullWidth: true,
                          onClicked: () async {
                            await getvehicleController.getVehicleapi(
                              "${locationController.currentPosition.value?.latitude},${locationController.currentPosition.value?.longitude}",
                              "${locationController.dropPosition.value?.latitude},${locationController.dropPosition.value?.longitude}",
                              "city",
                            );
                            if (getvehicleController.getvehicleStatus.value ==
                                true) {
                              CustomNavigator.push(
                                context,
                                GoRentals(),
                                transition: TransitionType.slideLeft,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: CustomText(
                                    text:
                                        "${getvehicleController.getvehicleMessage.toString()}",
                                  ),
                                ),
                              );
                            }
                          },
                          backgroundColor: AppColors.primaryRed,
                          textColor: AppColors.white,
                          fontSize: w * 0.042,
                          height: w * 0.120,
                          radius: 12.0,
                          isLoading: false,
                          padding: EdgeInsets.symmetric(horizontal: w * 0.04),
                        )
                        .animate()
                        .fade(duration: 1000.ms, curve: Curves.easeInOut)
                        .scale(
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1, 1),
                        ),
              ),

              SizedBox(height: w * 0.05),
            ],
          ),
        ),
      ),
    );
  }
}
