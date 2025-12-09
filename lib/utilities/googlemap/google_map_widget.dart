import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../controllers/socket_controller.dart';

class GoogleMapWidget extends StatelessWidget {
  final LatLng initialPosition;
  final Set<Marker> markers;
  final Function(GoogleMapController)? onMapCreated;
  final Set<Circle> circles;
   GoogleMapWidget({
    super.key,
    required this.initialPosition,
    required this.markers,
    this.onMapCreated,  required this.circles,
  });
  final SocketController socketController = Get.put(SocketController());
  @override
  Widget build(BuildContext context) {
    print("socketController.driverMarkers.values.toSet()${socketController.driverMarkers.values.toSet()}");
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target:
        //LatLng(23.298790, 77.395607),
        initialPosition,
        zoom: 16
      ),
      //markers: markers,

      circles: circles,
mapToolbarEnabled: true,
      buildingsEnabled: true,
      myLocationEnabled: true,          // 🔵 Blue dot enabled
      myLocationButtonEnabled: true,
     onMapCreated: (controller) {
       socketController.mapController.value = controller;
    },
      zoomControlsEnabled: true,
      markers: Set<Marker>.of(
        socketController.driverMarkers.values,
      ),
      // we use custom marker
    );
  }
}

