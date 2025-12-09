import 'package:get/get.dart';

class GenderController extends GetxController {
  RxString selectedGender = "".obs; // initially empty

  void setGender(String gender) {
    selectedGender.value = gender;
  }

  void updateGender(String gender) {
    selectedGender.value = gender;
  }

  void clearGender() {
    selectedGender.value = '';
  }
}
