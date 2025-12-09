import 'package:get/get.dart';

class RideAcceptController extends GetxController {
  RxBool rideAccepted = false.obs;

  RxMap<String, dynamic> acceptedData = <String, dynamic>{
    "driver": {},
    "vehicle": {},
    "otp": "",
  }.obs;

  void setAcceptedRide(Map data) {
    acceptedData.value = Map<String, dynamic>.from(data);
    rideAccepted.value = true;

    print("🚕 RIDE ACCEPTED DATA => $acceptedData");
  }
}
