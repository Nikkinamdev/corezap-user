import 'dart:convert';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/apis/urls.dart';

import '../models/get_ride_historyModel.dart';
import '../models/get_vehicle_model.dart';

class RidesApiController extends GetxController {
  RxBool loading = false.obs;
  var getvehicle = GetVehicleDataModel().obs;
  RxBool getvehicleStatus = false.obs;
  RxString getvehicleMessage = "".obs;
  var getRide = GetRideHistoryModel().obs;
  int page = 1;
  bool hasMore = true;
  List allHistory = [];
  RxInt selectedCabIndex = (-1).obs;

  Future<void> getVehicleapi(
    String origin,
    String destination,
    String city,
  ) async {
    try {
      loading.value = true;
      print("Fetching Vehicle Details...");

      // Encode parameters properly
      final encodedOrigin = Uri.encodeComponent(origin);
      final encodedDestination = Uri.encodeComponent(destination);

      final url =
          "${Urls.baseUrl}/getAllVehicleWithFare?origin=$encodedOrigin&destination=$encodedDestination&city=${"68a6e4da49b9475152de26e8"}";

      print("Final URL: $url");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${SessionManager.getToken()}",
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        print("Response Data: $jsonData");
        getvehicleStatus.value = true;
        getvehicleMessage.value = jsonData['message'];
        getvehicle.value = GetVehicleDataModel.fromJson(jsonData);
        print("getvehicleMessage${getvehicleMessage.value}");
        print("getvehicleMessage${getvehicleMessage.value}");
        print("Vehicle Count: ${getvehicleStatus.value}");
      } else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception in getVehicle(): $e");
    } finally {
      loading.value = false;
    }
  }

  Future<void> getRideHistory({bool loadMore = false}) async {
    if (loading.value) return;

    try {
      loading.value = true;

      if (!loadMore) {
        page = 1;
        hasMore = true;
        allHistory.clear();
      }

      final url = "${Urls.baseUrl}/order/history?page=$page&limit=10";

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${SessionManager.getToken()}",
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        final data = jsonData["data"];

        if (data != null && data.length > 0) {
          allHistory.addAll(data);

          if (data.length < 10) {
            hasMore = false;
          } else {
            page++;
          }
        }

        getRide.value = GetRideHistoryModel.fromJson(jsonData);
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      loading.value = false;
    }
  }
}
