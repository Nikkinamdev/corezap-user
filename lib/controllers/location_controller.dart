import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indrive/controllers/socket_controller.dart';
import 'package:location/location.dart' as loc;

class LocationController extends GetxController {
  Rx<LatLng?> currentPosition = Rx<LatLng?>(null);
  RxSet<Marker> markers = <Marker>{}.obs;

  RxString currentAddress = "".obs;
  Rx<LatLng?> dropPosition = Rx<LatLng?>(null);
  RxString dropAddress = "".obs;

  Rx<LatLng?> selectedPosition = Rx<LatLng?>(null);
  var accuracy = 0.0.obs;

  GoogleMapController? mapController;
  final SocketController socketController = Get.put(SocketController());

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
    startLiveLocationUpdates(); // 🔥 AUTO UPDATE EVERY 3 SECONDS
  }

  // 🔥 LIVE LOCATION LOOP
  void startLiveLocationUpdates() async {
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5, // update on movement
      ),
    ).listen((Position pos) {
      currentPosition.value = LatLng(pos.latitude, pos.longitude);
      accuracy.value = pos.accuracy;

      // Send location to socket
      socketController.sendRiderLocation(pos.latitude, pos.longitude);

      // Move map while user moves
      if (mapController != null) {
        mapController!.animateCamera(
          CameraUpdate.newLatLng(
            LatLng(pos.latitude, pos.longitude),
          ),
        );
      }
    });
  }

  // 🔥 ONE-TIME CURRENT LOCATION CALL
  Future<void> getCurrentLocation() async {
    try {
      currentAddress.value = "Fetching location...";

      // Service Check
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        final loc.Location location = loc.Location();
        bool enabled = await location.requestService();
        if (!enabled) {
          Get.snackbar("Error", "Please enable location services");
          return;
        }
      }

      // Permission Check
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        Geolocator.openAppSettings();
        return;
      }

      // Get Position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      currentPosition.value = LatLng(position.latitude, position.longitude);
      accuracy.value = position.accuracy;

      // Animate camera
      if (mapController != null) {
        mapController!.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: currentPosition.value!,
              zoom: 16,
            ),
          ),
        );
      }

      // Send initial location to socket
      socketController.sendRiderLocation(
        position.latitude,
        position.longitude,
      );

      // Address
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark p = placemarks.first;
        currentAddress.value = [
          if (p.street?.isNotEmpty ?? false) p.street,
          if (p.subLocality?.isNotEmpty ?? false) p.subLocality,
          if (p.locality?.isNotEmpty ?? false) p.locality,
        ].join(", ");
      } else {
        currentAddress.value = "Current Location";
      }
    } catch (e) {
      currentAddress.value = "";
      Get.snackbar("Error", "Error getting location: $e");
    }
  }
}
