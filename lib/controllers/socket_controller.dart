import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/controllers/ride_accept_controller.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketController extends GetxController {
  late IO.Socket socket;

  RxMap<String, Marker> driverMarkers = <String, Marker>{}.obs;
  Map<String, LatLng> previousPositions = {};

  BitmapDescriptor? bikeIcon;

  Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  final rideAcceptController = Get.put(RideAcceptController());

  @override
  void onInit() {
    loadDriverIcon();
    connectSocket();
    super.onInit();
  }

  /// Load Rapido bike icon
  Future<void> loadDriverIcon() async {
    bikeIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(70, 70)),
      "assets/icons/Logo.png",
    );
  }

  void connectSocket() {
    socket = IO.io(
      "https://corezap.smarttechbros.com/",
      IO.OptionBuilder()
          .setTransports(['websocket', 'polling'])
          .setAuth({"token": SessionManager.getToken()})
          .enableForceNew()
          .enableReconnection()
          .build(),
    );

    socket.onConnect((_) {
      print("🟢 SOCKET CONNECTED");
      socket.emit("rider:join", {"riderId": SessionManager.getUserIdId()});
    });
    socket.onAny((event, data) {
      print("🔥 SOCKET EVENT: $event");
      print("📦 DATA: $data");
    });

    socket.on("rider:nearby-drivers", (drivers) {
      print("📍 Nearby Drivers: $drivers");
      updateDriverMarkers(drivers);
    });
    socket.on("ride:accepted", (data) {
      print("🔥🔥 RIDE ACCEPTED EVENT RECEIVED 🔥🔥");
      print("DATA FROM SOCKET: $data");

      rideAcceptController.setAcceptedRide(data);
    });
  }

  /// SEND RIDER LOCATION
  void sendRiderLocation(double lat, double lng) {
    print("ridelat${lat}");
    print("longgggggggg${lng}");
    socket.emit("rider:location", {"latitude": lat, "longitude": lng});
  }

  /// UPDATE DRIVER MARKERS
  void updateDriverMarkers(dynamic driversList) {
    // Clear old markers if the list is empty
    if (driversList.isEmpty) {
      driverMarkers.clear();
      previousPositions.clear();
      driverMarkers.refresh();
      print("No nearby drivers. Cleared markers.");
      return;
    }

    for (var driver in driversList) {
      String id = driver["driverId"].toString();

      double lat = double.tryParse(driver["location"]["lat"].toString()) ?? 0.0;
      double lng = double.tryParse(driver["location"]["lng"].toString()) ?? 0.0;

      LatLng newPos = LatLng(lat, lng);
      LatLng? oldPos = previousPositions[id];

      // First time adding driver marker
      if (oldPos == null) {
        previousPositions[id] = newPos;

        driverMarkers[id] = Marker(
          markerId: MarkerId(id),
          position: newPos,
          icon: bikeIcon ?? BitmapDescriptor.defaultMarker,
          rotation: 0,
          anchor: const Offset(0.5, 0.5),
        );
      } else {
        animateDriverMovement(id, oldPos, newPos);
      }

      previousPositions[id] = newPos;
    }

    driverMarkers.refresh();
  }

  /// RAPIDO STYLE SMOOTH MOVEMENT
  void animateDriverMovement(String id, LatLng from, LatLng to) async {
    const int steps = 30;
    const int delayMs = 15;

    double bearing = getBearing(from, to);

    for (int i = 0; i <= steps; i++) {
      double lat = from.latitude + (to.latitude - from.latitude) * (i / steps);
      double lng =
          from.longitude + (to.longitude - from.longitude) * (i / steps);

      driverMarkers[id] = Marker(
        markerId: MarkerId(id),
        position: LatLng(lat, lng),
        icon: bikeIcon ?? BitmapDescriptor.defaultMarker,
        rotation: bearing,
        anchor: const Offset(0.5, 0.5),
      );

      driverMarkers.refresh();
      await Future.delayed(const Duration(milliseconds: delayMs));
    }
  }

  /// BEARING CALCULATION
  double getBearing(LatLng start, LatLng end) {
    double lat1 = start.latitude * pi / 180;
    double lat2 = end.latitude * pi / 180;
    double dLon = (end.longitude - start.longitude) * pi / 180;

    double y = sin(dLon) * cos(lat2);
    double x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(dLon);

    double bearing = atan2(y, x);
    bearing = bearing * 180 / pi;
    return (bearing + 360) % 360;
  }
}
