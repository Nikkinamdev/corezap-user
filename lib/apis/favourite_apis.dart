import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/apis/urls.dart';
import 'package:indrive/controllers/favorites_controller.dart';

import '../models/get_all_favourites.dart';

class FavoritesController extends GetxController {
  RxBool loading = false.obs;
  var favouritesModel = GetAllFavouritesModel().obs;

  Future<void> getfavourites() async {
    try {
      loading.value = true;
      print("Fetching favourite addresses...");

      final response = await http.get(
        Uri.parse("${Urls.baseUrl}/address/favourites"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${SessionManager.getToken().toString()}",
        },
      );
      print("Response Data bodyyyyyy: ${response.body}");
      print("Response Data bodyyyyyy: ${SessionManager.getToken().toString()}");
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");

        // Parse JSON into model
        favouritesModel.value = GetAllFavouritesModel.fromJson(jsonData);

        print("Parsed Favourites Countt: ${favouritesModel.value.count}");
      } else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception in getFavourites(): $e");
    } finally {
      loading.value = false;
    }
  }

  Future<void> Deletefavourites(String? userid) async {
    try {
      loading.value = true;
      print("Fetching favourite addresses...");
      print("userrrrrrrrr${userid}");
      print("token${SessionManager.getToken().toString()}");
      final response = await http.delete(
        Uri.parse("${Urls.baseUrl}/address/${userid}"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${SessionManager.getToken().toString()}",
        },
      );
      print("Response Data bodyyyyyy: ${response.body}");
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");
      } else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception in getFavourites(): $e");
    } finally {
      loading.value = false;
    }
  }
}
