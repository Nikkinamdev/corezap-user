import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:indrive/apis/favourite_apis.dart';

class LikeController extends GetxController {
  RxMap<String, bool> likeStatus = <String, bool>{}.obs;

  final favoritesDataController = Get.find<FavoritesController>();

  // Only one action: DISLIKE (remove)
  Future<void> dislike(String id) async {
    likeStatus[id] = false; // update UI immediately
    await favoritesDataController.Deletefavourites(id);
  }

  bool isLiked(String id) {
    return likeStatus[id] ?? true; // default TRUE (liked)
  }
}
