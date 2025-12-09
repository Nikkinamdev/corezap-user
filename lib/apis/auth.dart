import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:indrive/apis/auth_storage.dart';
import 'package:indrive/apis/session_manager.dart';
import 'dart:convert';

import 'package:indrive/apis/urls.dart';
import 'package:path/path.dart';

class Auth extends GetxController {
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
  RxBool isLoggedIn = false.obs;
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

  void setProfileImage(File file) {
    profileImage.value = file;
  }

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus(); // Auto-check on app start
  }

  // check user exist
  Future<void> userExistApi(String number) async {
    try {
      loading.value = true;
      print("Running checkUserExist");
      print("Phone Number: $number");

      phoneNumber.value = number;

      final response = await http.get(
        Uri.parse("${Urls.baseUrl}/isUserExist?phone=$number"),
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");

        userExist.value = jsonData['success'];
        print(userExist.value);
        // userExistMessage.value = jsonData['message'] ?? '';
      } else {
        print(" API Error - Status Code: ${response.statusCode}");
        print("Response Body: ${response.body}");
        // userExist.value = false;
        print(userExist.value);
        userExistMessage.value =
            "Something went wrong! (${response.statusCode})";
      }
    } catch (e) {
      print(" Exception in userExistApi: $e");
      userExist.value = false;
      userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }

  // signup
  Future<void> registerUserApi(String number, String name, String email) async {
    try {
      loading.value = true;
      print("Running signup");
      print("Phone Number: $number");

      phoneNumber.value = number;

      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/registerLoginUser"),
        body: {"name": name, "email": email, "phone": phoneNumber.value},
      );
      print("Response Data: ${response.body}");
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");
        sendOtpSuccessfully.value = jsonData['success'];
        print(sendOtpSuccessfully.value);

        signupSuccess.value = jsonData['success'];
        print(signupSuccess.value);
      } else {
        print(" API Error - Status Code: ${response.statusCode}");
        print("Response Body: ${response.body}");
      }
    } catch (e) {
      print(" Exception in registerLoginSignup: $e");
      userExist.value = false;
      userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }

  // send otp
  Future<void> sendOtpApi() async {
    try {
      // loading.value = true;
      print("Running sentOtp");
      print("Phone Number: ${phoneNumber.value}");

      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/registerLoginUser"),
        body: {
          // "name": "Rohit",
          // "email": "rohit@zohomail.in",
          "phone": phoneNumber.value,
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");

        sendOtpSuccessfully.value = jsonData['success'];
        print(sendOtpSuccessfully.value);
        // userExistMessage.value = jsonData['message'] ?? '';
      } else {
        print(" API Error - Status Code: ${response.statusCode}");
        print("Response Body: ${response.body}");
        // userExist.value = false;
        // userExistMessage.value =
        //     "Something went wrong! (${response.statusCode})";
      }
    } catch (e) {
      print(" Exception in sendOtpSuccessfully: $e");
      userExist.value = false;
      userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }

  //  --- verify otp----
  Future<void> verifyOtpApi(String passKey) async {
    try {
      // loading.value = true;
      print("Running verify otp");
      print("otp: ${otp.value}");

      final response = await http.post(
        Uri.parse("${Urls.baseUrl}/verifyOtp"),
        body: {"phone": phoneNumber.value, "otp": passKey},
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Dataverify otp  : $jsonData");

        otpVerify.value = jsonData['success'];
        userName.value = jsonData['user']['name'];
        userEmail.value = jsonData['user']['email'];
        userId.value = jsonData['user']['_id'];
        print(userName.value);
        print(userEmail.value);
        //  print(userId.value);
        print(otpVerify.value);
        String token = jsonData["token"];
        print(token);
        //print(userId);
        await SessionManager.saveSession(token: token, userId: userId.value);
        print(SessionManager.getToken());
        print("useriddddddddd${SessionManager.getUserIdId()}");
      } else {
        print(" API Error - Status Code: ${response.statusCode}");
        print("Response Body: ${response.body}");
        // userExist.value = false;
        // userExistMessage.value =
        //     "Something went wrong! (${response.statusCode})";
      }
    } catch (e) {
      print(" Exception in otpVerify: $e");
      userExist.value = false;
      userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }

  Future<void> checkLoginStatus() async {
    final savedToken = await SessionManager.getToken();

    if (savedToken != null && savedToken.isNotEmpty) {
      token.value = savedToken;
      isLoggedIn.value = true;
      print("Auto Login Success - Token Found");
    } else {
      isLoggedIn.value = false;
    }
  }

  // get user by id
  Future<void> getUserById() async {
    try {
      loading.value = true;
      print("Running get user by id");

      String? token = await AuthStorage.getToken();
      print("Token: $token");

      final response = await http.get(
        Uri.parse(
          "${Urls.baseUrl}/getUserById/${SessionManager.getUserIdId()}",
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${SessionManager.getToken()}',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        print("Response Data: $jsonData");

        userByIdSuccess.value = jsonData['success'];
        print(userByIdSuccess.value);
        userName.value = jsonData['user']['name'];
        phoneNumber.value = jsonData['user']['phone'].toString();
        print(phoneNumber.value);
        final imgPath = jsonData['user']['image'] ?? '';
        if (imgPath.isNotEmpty) {
          userImage.value =
              "https://leadkart.in-maa-1.linodeobjects.com/$imgPath";
        } else {
          userImage.value = '';
        }

        //  final imgPath = jsonData['user']['image'] ?? '';
        // if (imgPath.isNotEmpty) {
        //   profileImageUrl.value = "https://corezap.framekarts.com/$imgPath";
        // } else {
        //   profileImageUrl.value = '';
        // }

        print("User Name: ${userName.value}");
        print("Profile Image: ${profileImageUrl.value}");

        print(userByIdSuccess.value);
      } else {
        print(" API Error - Status Code: ${response.statusCode}");
        print("Response Body: ${response.body}");
      }
    } catch (e) {
      print(" Exception in user by id: $e");
      userExist.value = false;
      userExistMessage.value = "An error occurred. Please try again.";
    } finally {
      loading.value = false;
    }
  }

  // update profile

  // for basename()

  Future<void> updateUserProfile({
    String? name,
    String? email,
    File? image,
  }) async {
    try {
      loading.value = true;
      print("Running updateUserProfile (Multipart method)");

      String? token = await AuthStorage.getToken();
      print("Token: $token");

      var request = http.MultipartRequest(
        'PUT',
        Uri.parse(
          "${Urls.baseUrl}/updateUserProfile/${SessionManager.getUserIdId()}",
        ),
      );

      request.headers.addAll({
        'Authorization': 'Bearer ${SessionManager.getToken()}',
      });

      if (name != null && name.isNotEmpty) request.fields['name'] = name;
      if (email != null && email.isNotEmpty) request.fields['email'] = email;

      //  image add karo agar file select hui hai
      if (image != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'image',
            image.path,
            filename: basename(image.path),
          ),
        );
      }
      print(image);
      print("Sending request...");
      var response = await request.send();

      var responseBody = await response.stream.bytesToString();
      print("Response Code: ${response.statusCode}");
      print("Response Body profile: $responseBody");

      if (response.statusCode == 200) {
        print(" Profile updated successfully!");
        final jsonData = jsonDecode(responseBody);

        if (jsonData['success'] == true) {
          //  Update your variables with the latest values
          userName.value = jsonData['user']['name'] ?? '';
          final imagePath = jsonData['user']['image'];
          print(imagePath);
          if (imagePath != null && imagePath.isNotEmpty) {
            userImage.value =
                "https://leadkart.in-maa-1.linodeobjects.com/$imagePath";

            profileImagePath.value = ''; // clear local image (important)
          }

          // userEmail.value = jsonData['user']['email'] ?? '';
          // userPhone.value = jsonData['user']['phone'].toString();

          print(" Profile updated successfully!");
          print("Name: ${userName.value}");
          // print("Email: ${userEmail.value}");
          // print("Phone: ${userPhone.value}");
        } else {
          print("Failed: ${jsonData['message']}");
        }
      } else {
        print("Error updating profile: ${response.statusCode}");
      }
    } catch (e) {
      print(" Exception in updateUserProfile: $e");
    } finally {
      loading.value = false;
    }
  }

  //   Future<void> otpVerifyApi(String otp) async {
  //    try{
  //      loading.value = true;
  //      print("otrverify api run");
  //      final response = await http.post(
  //        Uri.parse("${Urls.baseUrl}${Urls.verifyOtpUrl}"),
  //        body: {
  //          "phone": phoneNumber.value,
  //          "otp": otp,
  //          "userType": role.value, //'Customer', 'ShopOwner'
  //          "FcmToken": "",
  //          "deviceId": "",
  //        },
  //      );
  //      if (response.statusCode == 200) {
  //        final json = jsonDecode(response.body);
  //        successotpverify.value = json['success'];
  //        print(successotpverify.value);
  //        token.value = json['token'];
  //        print(token.value);
  //        userId.value = json['user']['_id'];
  //        userType.value = json['user']['userType'];
  //        print(userType.value);
  //        print(userId.value);
  //      } else {
  //        print("faild otp verify");
  //        loading.value = false;
  //      }
  //    }catch(e){
  //      loading.value = false;
  //      print(e);
  //    }
  //   }

  //   Future<void> sentOtpApi(

  //   ) async {
  //     print("sentOtpApi running");
  //     print(phoneNumber.value);
  //     print(role);
  //     final response = await http.post(
  //       Uri.parse("${Urls.baseUrl}${Urls.sentOtpUrl}"),
  //       body: {
  //         "name": "",
  //         "shopName": "",
  //         "phone": phoneNumber.value,
  //         "userType": role.value, //'Customer', 'ShopOwner'
  //       },
  //     );
  //     if (response.statusCode == 200) {
  //       final jsonData = jsonDecode(response.body);
  //       print(jsonData['success']);
  //       print(jsonData['message']);
  //       print(jsonData['otp']);
  //       successotpsent.value = jsonData['success'];
  //       // if (!jsonData['success']) {
  //       //   ScaffoldMessenger.of(context).showSnackBar(
  //       //     SnackBar(content: Text(jsonData['message'] ?? "Failed to send OTP")),
  //       //   );
  //       // }
  //     }
  //   }

  //   Future<void> getUserByIdApi() async {
  //     try {
  //       print("Get User By id Api");
  //       print(userId);

  //       final response = await http.get(
  //         Uri.parse("${Urls.baseUrl}${Urls.getUserByIdUrl}/$userId"),
  //         headers: {
  //           'Authorization': token.value,
  //           'Content-Type': 'application/json',
  //         },
  //       );

  //       if (response.statusCode == 200) {
  //         final jsonData = jsonDecode(response.body);
  //         print(jsonData);
  //         print(jsonData['message']);
  //         print(jsonData['user']['phone']);
  //         name.value = jsonData['user']['name'] ?? '';
  //         shopName.value = jsonData['user']['shopName'] ?? '';
  //         phoneNumber.value = jsonData['user']['phone'] ?? '';
  //         email.value = jsonData['user']['email'] ?? '';
  //         userAddress.value = jsonData['user']['userAddress'] ?? '';
  //         profileImage.value = jsonData['user']['image'] ?? '';
  //         shopOwnerHomeImage.value = jsonData['user']['price']?['image'] ?? '';
  //       //  print(profileImage.value);
  //     //    print("${Urls.bucketLink}/${profileImage.value}");
  //         landmark.value = jsonData['user']['landmark'] ?? '';
  //         pinCode.value = jsonData['user']['pinCode']?.toString() ?? '';
  //         district.value = jsonData['user']['district'] ?? '';
  //         state.value = jsonData['user']['state'] ?? '';
  //         print("Image path from API: ${jsonData['user']['price']?['image']}");
  //         print("Full image URL: ${Urls.bucketLink}/${shopOwnerHomeImage.value}");
  //       // shopOwnerHomeImage.value = jsonData['user']['price']['image'] ;
  //        print("${Urls.bucketLink}");

  //         print(shopOwnerHomeImage.value);
  //         userModel.value = GetUserByIdModel.fromJson(jsonData);
  //       } else {
  //         print("response statuscode ${response.statusCode}");
  //       }
  //     } catch (e) {
  //       print(e);
  //     }
  //   }
  //   //================= APi===========
  //   Future<void> getHomePageDataApi() async {
  //  try{
  //    print("HomePage api running");
  //     print(userId.value);
  //    print(role);
  //    final response = await http.post(
  //      Uri.parse("${Urls.baseUrl}${Urls.getHomePageDataUrl}/$userId"),headers:
  //    {
  //      'Authorization' : token.value,
  //      'Content-Type': 'application/json',
  //    },
  //      body: jsonEncode({
  //        "filter":"",  //range, today
  //        "startDate":"",
  //        "endDate":"" //'Customer', 'ShopOwner'
  //      }),
  //    );
  //    if (response.statusCode == 200) {
  //      final jsonData = jsonDecode(response.body);
  //      print(jsonData['success']);
  //      print(jsonData['message']);
  //     totalSells.value = jsonData['data']['totalSells'];
  //      todaySell.value = jsonData['data']['todaySell'];
  //      totalReplaces.value = jsonData['data']['totalReplaces'];
  //      pendingReplacements.value = jsonData['data']['pendingReplacements'];
  //    print(totalSells.value);
  //    print(jsonData);

  //    }else{
  //      print("failed get home page data with statusCode : ${response.statusCode}");
  //    }
  //  }catch(e){
  //    print(e);
  //  }
  //   }
  //    Future<void> getProfileImageFromGallery() async{
  //       print("getProfileImageFromGallery");
  //      ImagePicker pick = ImagePicker();
  //      final image = await pick.pickImage(source: ImageSource.gallery);
  //     if (image != null) {
  //       print("getprofile 1");
  //       tempProfileImage.value = image.path.toString();
  //       print(tempProfileImage.value);
  //     }

  //    }
  //     void saveProfileImage() {
  //     if(tempProfileImage.isNotEmpty){
  //       print("saveProfileImage");
  //       profileImage.value = tempProfileImage.value;

  //       tempProfileImage.value = '';
  //     }
  //    }

  //   Future<void> updateUserProfile() async {
  //     try {
  //    //   isLoading(true);

  // print(email.value);
  //       final response = await http.put(
  //         Uri.parse("${Urls.baseUrl}${Urls.updateUserProfileUrl}/$userId"),
  //         headers: {
  //           'Authorization': token.value,
  //           'Content-Type': 'application/json',
  //         },
  //         body: jsonEncode({
  //           'name': name.value,
  //           'shopName': shopName.value,
  //           'phone': phoneNumber.value,
  //           'email': email.value,
  //           'userAddress': userAddress.value,
  //           'landmark': landmark.value,
  //           'pinCode': pinCode.value,
  //           'district': district.value,
  //           'state': state.value,
  //         //  'image': profileImage.value,
  //         }),
  //       );

  //       if (response.statusCode == 200) {
  //         final updateResponse = UpdateUserResponse.fromJson(jsonDecode(response.body));
  //       //  Get.snackbar('Success', updateResponse.message);
  //         print(jsonDecode(response.body));

  //         name.value = updateResponse.user!.name!;

  //         shopName.value =updateResponse.user!.shopName ?? '';
  //         phoneNumber.value = updateResponse.user!.phone ?? '';
  //         email.value = updateResponse.user!.email ?? '';
  //         userAddress.value = updateResponse.user!.userAddress ?? '';
  //         landmark.value = updateResponse.user!.landmark ?? '';
  //         pinCode.value = updateResponse.user!.pinCode ?? '';
  //         district.value = updateResponse.user!.district ?? '';
  //         state.value = updateResponse.user!.state ?? '';
  //       //  profileImage.value = updateResponse.user!.image ?? '';

  //       } else {
  //        print( 'Failed to update profile status code: ${response.statusCode}');
  //       }
  //     } catch (e) {
  //      print(e);
  //     } finally {
  //      // isLoading(false);
  //     }
  //   }
}
