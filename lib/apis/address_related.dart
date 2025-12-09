import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/auth_storage.dart';
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/apis/urls.dart';
import 'package:indrive/models/favourities_address_model.dart';

class AddressRelated extends GetxController {
  var tempProfileImage = ''.obs;
  RxString userImage = ''.obs;

  RxBool loading = false.obs;

  // profile data
  RxString shopName = ''.obs;
  RxString email = ''.obs;
  RxString userAddress = ''.obs;
  RxString landmark = ''.obs;
  RxString pinCode = ''.obs;
  RxString district = ''.obs;
  RxString state = ''.obs;

  //===========
  RxString role = ''.obs;

  RxString userExistMessage = ''.obs;
  RxBool successotpverify = false.obs;
  RxString token = ''.obs;
  RxBool successotpsent = false.obs;

  // Rx<GetUserByIdModel?> userModel = Rx(GetUserByIdModel());
  RxString shopOwnerHomeImage = ''.obs;
  RxString name = ''.obs;
  RxString userType = ''.obs;
  RxInt currentIndex = 0.obs;

  // wallet params
  // new
  RxString userName = ''.obs;
  RxString userEmail = ''.obs;
  RxString userId = ''.obs;

  RxString phoneNumber = ''.obs;
  RxBool userExist = false.obs;
  RxBool userByIdSuccess = false.obs;

  RxBool signupSuccess = false.obs;

  RxBool sendOtpSuccessfully = false.obs;
  RxBool otpVerify = false.obs;
  var profileImagePath = ''.obs;

  // user by id data
  var profileImageUrl = ''.obs;

  RxString otp = "".obs;

  var profileImage = Rx<File?>(null);

  // favourities address data model
  Rx<FavouritiesAddressModel> favouriteAddressModel =
      FavouritiesAddressModel().obs;

  void setProfileImage(File file) {
    profileImage.value = file;
  }

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  // favourities addresses api
  Future<void> getFavourites() async {
    try {
      loading.value = true;
      print("Running get favourites");
      print("Bearer ${SessionManager.getToken().toString()}");
      final response = await http.get(
        Uri.parse("${Urls.baseUrl}/address/favourites"),
        headers: {
          "Authorization": "Bearer ${SessionManager.getToken().toString()}",
        },
      );
      print("fvrt response${response.body}");
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data from fvrt addresses: $jsonData");

        favouriteAddressModel.value = FavouritiesAddressModel.fromJson(
          jsonData,
        );
      } else {
        print(" API Error - Status Code: ${response.statusCode}");
        print("Response Body: ${response.body}");
      }
    } catch (e) {
      print(" Exception in get favourities: $e");
      // userExist.value = false;
      // userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }

  // signup
  Future<void> addAddressApi(
    String? Label,
    String? fullAddress,
    List? coordinates,
    String? landmark,
  ) async {
    try {
      loading.value = true;
      print("Running add address");

      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/address/favourites"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${SessionManager.getToken().toString()}",
        },
        body: jsonEncode({
          "label": Label,
          "fullAddress": fullAddress,
          "location": {"coordinates": coordinates},
          "landmark": landmark,
        }),
      );
      print("fullAddressfullAddress${coordinates}");
      print("response add fav${response.body}");
      if (response.statusCode == 201) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");

        sendOtpSuccessfully.value = jsonData['success'];
        signupSuccess.value = jsonData['success'];
      } else {
        print("API Error Code: ${response.statusCode}");
        print("API Error Body: ${response.body}");
      }
    } catch (e) {
      print("Exception in registerLoginSignup: $e");
      userExist.value = false;
      userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }
}
