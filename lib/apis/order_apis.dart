import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/apis/urls.dart';
import 'package:indrive/controllers/favorites_controller.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';
import 'package:path/path.dart';

import '../models/get_all_favourites.dart';
import '../screens/home_screens/rental_screens/waiting_rider_screen.dart';

class OrderApisController extends GetxController {
  RxBool loading = false.obs;
  RxBool orderstatus = false.obs;
  RxString orderMessage = "".obs;
RxString cancelRideMessage="".obs;
  RxBool cancelRideStatus = false.obs;
  RxString OrderId="".obs;
  RxMap<String, dynamic> getCurrentOrder = <String, dynamic>{}.obs;
  Future<void> orderBook(
    String vehicleType,
    String StartLat,
    String StartLng,
    String EndLat,
    String EndLng,
    String StartAddress,
    String EndAddress,
    String distance,
    String duration,
    String totalFare,
    String paymentMethod,
    String orderType,
    String weather,
    String traffic,
    String promocodeID,
  ) async {
    try {
      loading.value = true;
      print("Fetching orderrrr addresses...");
      print("iddddddddd${SessionManager.getUserIdId()}");
      print("PromocodeIdddddd${promocodeID}");
      final body = jsonEncode({
        // "userId": SessionManager.getUserIdId(),
        "vehicleType": vehicleType,

        "startLocation": {
          "type": "Point",
          "coordinates": [StartLat, StartLng],
          "address": StartAddress,
        },

        "endLocation": {
          "type": "Point",
          "coordinates": [EndLat, EndLng],
          "address": EndAddress,
        },

        "distance": distance,
        //    double.parse(distance).toInt(),
        "duration": duration,
        //duration,
        "totalFare": totalFare,

        //totalFare,
        "paymentMethod": "Cash",
        "orderType": orderType,

        "weather": weather,
        "traffic": traffic,
        "promoCodeId": promocodeID,
      });

      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/order/create"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${SessionManager.getToken()}",
        },
        body: body,
      );
      print("vehicletypeeeeeeee${vehicleType}");
      print("Response Data booking: ${response.body}");
      print("orderrrrrrrrrrrrrridddd${SessionManager.getOrderId()}");
      //print("orderrrrrrrrrrrrrridddd${OrderId.value}");
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        orderstatus.value = jsonData['success'];
        orderMessage.value = jsonData['message'];
        OrderId.value=jsonData["data"]['_id'];
        SessionManager.saveOrderId(jsonData["data"]['_id'].toString());
        print("session orderiddddddddd${SessionManager.getOrderId()}");
        print("orderrrrrrrrrrrrrriddd${OrderId.value}");
        print("Response Data booking decoded: $jsonData");
      } else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      loading.value = false;
    }
  }
  Future<void> cancelRide(String? cancelReason, String? orderId) async {
    try {
      loading.value = true;

      final body = jsonEncode({"cancellationReason": cancelReason});

      final response = await http.patch(
        Uri.parse("${Urls.baseUrl}/order/cancel/$orderId"),  // FIXED URL
        headers: {
          "Content-Type": "application/json",
          "Authorization": SessionManager.getToken().toString(),
        },
        body: body,
      );
      print("Response cancel rideeeeee: $orderId");
      print("Response cancel rideeeeee: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        cancelRideStatus.value = jsonData['success'];
        cancelRideMessage.value = jsonData['message'];
      } else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      loading.value = false;
    }
  }
  Future<void> GetCurrentOrder(context) async {
    try {
      loading.value = true;



      final response = await http.get(
        Uri.parse("${Urls.baseUrl}/order/current"),  // FIXED URL
        headers: {
          "Content-Type": "application/json",
          "Authorization": SessionManager.getToken().toString(),
        },

      );

      print("Response get current order: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        // Save order in GetX variable
       getCurrentOrder.value = jsonData['order'];

        // Save in session
        // SessionManager.saveCurrentOrder(jsonData['order'].toString());
        //
        // print("session current orderrrrrrrrrr ${SessionManager.getcurrentOrder()}");

        // 👉 CHECK IF ORDER EXISTS
        print("json data  orderrrrrrrrrrr${jsonData['order']}");
        if (jsonData['order'] != null && jsonData['order'].isNotEmpty) {
          // Navigate to waiting screen
   CustomNavigator.push(context, WaitingRiderScreen());
        } else {
          // No active order → go home

        }
      }
      else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      loading.value = false;
    }
  }
}
