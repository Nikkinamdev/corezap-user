import 'package:get/get.dart';

class FavoriteController extends GetxController {
  // Store favorites for pickup and drop separately (for clarity)
  var favoriteLocation = ''.obs;

  // Toggle pickup favorite
  void togglePickupFavorite(String placeName) {
    if (favoriteLocation.value == placeName) {
      favoriteLocation.value = ''; // remove favorite
    } else {
      favoriteLocation.value = placeName;
    }
  }

  // Toggle drop favorite
  void toggleDropFavorite(String placeName) {
    if (favoriteLocation.value == placeName) {
      favoriteLocation.value = '';
    } else {
      favoriteLocation.value = placeName;
    }
  }

  // Helper check
  bool isLocationFavorite(String placeName) =>
      favoriteLocation.value == placeName;
  //  bool isDropFavorite(String placeName) => favoriteLocation.value == placeName;
}
