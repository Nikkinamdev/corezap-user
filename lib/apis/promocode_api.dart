import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/apis/urls.dart';

class PromoCodeApi extends GetxController {
  RxBool loading = false.obs;
  RxList<bool> appliedList = <bool>[].obs;
  RxList<dynamic> promoList = <dynamic>[].obs;

  RxString savePromocode = "".obs;       // ✅ make it RxString
  RxString discountAmount = "0".obs;     // ✅ make it RxString

  Future<void> getPromocodes() async {
    try {
      loading.value = true;
      final response = await http.get(
        Uri.parse("${Urls.baseUrl}/promocodes/eligible"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${SessionManager.getToken()}',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        promoList.value = jsonData["data"] ?? [];
        appliedList.value = List.generate(promoList.length, (_) => false);
      } else {
        promoList.clear();
      }
    } catch (e) {
      promoList.clear();
    } finally {
      loading.value = false;
    }
  }

  void applyPromo(int index) {
    for (int i = 0; i < appliedList.length; i++) {
      appliedList[i] = i == index; // only one applied
    }
    savePromocode.value =
    appliedList[index] ? promoList[index]["_id"] : "";
    discountAmount.value =
    appliedList[index]
        ? promoList[index]["flatDiscountAmount"].toString()
        : "0";
  }
}
