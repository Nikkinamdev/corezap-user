import 'dart:async';

import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Controllers extends GetxController {
  RxString currentLocation = ''.obs;
  var selectedCabIndex = (-1).obs;
  RxInt selectedPaymentIndex = (-1).obs;
  RxBool checkBox = false.obs;

  // RxBool walletCheck = false.obs;
  // RxBool phonePayCheck = false.obs;
  // RxBool googlePayCheck = false.obs;
  // RxBool paytmCheck = false.obs;
  // RxBool amazonpayCheck = false.obs;
  // RxBool cashCheck = false.obs;

  RxInt selectButtonIndex = 0.obs;
  RxInt selectRentalHour = 1.obs;
  RxInt cabIndex = 0.obs;
  RxBool accepRide = false.obs;
  RxInt cancelRideReasonIndex = (-1).obs;
  RxInt rideExperiencesIndex = (-1).obs;

  RxBool paymentCashCheck = false.obs;
  RxBool paymentOtherCheck = false.obs;
  RxBool maxheightReach = false.obs;
  //? rating 1 to 5------------------

  RxString selectedDistance = "".obs;
  RxString selectedDuration = "".obs;
  RxString selectedFare = "".obs;
  RxString selectedweather = "".obs;
  RxString traffic = "".obs;
  RxString vehicletype="".obs;
  var selectedStars = 0.obs;

  void updateStars(int index) {
    selectedStars.value = index + 1;
  }

  //?--------------------------
  void checkBoxUpdate(value) {
    checkBox.value = value;
  }
}

class WalletButtonController extends GetxController {
  var selectedIndex = (-1).obs;

  void selectButton(int index) {
    selectedIndex.value = index;
  }

  void resetSelection() {
    selectedIndex.value = -1;
  }
}

class ShopHomeController extends Controllers {
  var mapController = Completer<GoogleMapController>();
  final CameraPosition kGooglePlex = const CameraPosition(
    target: LatLng(37.42796133580664, -122.085749655962),
    zoom: 14.4746,
  );
}
