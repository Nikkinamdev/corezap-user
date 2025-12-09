import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:indrive/apis/address_related.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/models/get_all_favourites.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

import '../../apis/auth.dart';
import '../../apis/favourite_apis.dart';
import '../../controllers/location_controller.dart';
import '../controllers/like_controller.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  AddressRelated addressRelatedController = Get.put(AddressRelated());
  FavoritesController favoritesDataController = Get.put(FavoritesController());
   LocationController locationController = Get.put(LocationController());
  Future<GetAllFavouritesModel>? favouritesFuture;
  Auth userID = Get.find<Auth>();
  final likeController = Get.put(LikeController());
  @override
  void initState() {
    super.initState();
    addressRelated(); // Old logic if needed
    favoritesDataController.getfavourites();
  }

  Future<GetAllFavouritesModel> loadFavourites() async {
    await favoritesDataController.getfavourites();
    return favoritesDataController.favouritesModel.value;
  }

  void addressRelated() async {
    await addressRelatedController.getFavourites();
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      favoritesDataController.getfavourites(); // runs once after build
    });
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        centerTitle: true,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .04),
          child: AppFonts.textPoppins(
            context,
            "Favourites",
            w * .05,
            FontWeight.w600,
            AppColors.black,
            TextAlign.center,
            TextOverflow.ellipsis,
          ),
        ),
      ),

      // 🔹 Pagination view using FutureBuilder + PageView
      body: Obx(() {
        final data = favoritesDataController.favouritesModel.value.data;

        // LOADING
        if (favoritesDataController.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // NO DATA
        if (data == null || data.isEmpty) {
          return const Center(child: Text("No favourite addresses"));
        }

        final favList = data;

        return Column(
          children: [
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: favList.length,
                itemBuilder: (context, index) {
                  final item = favList[index];

                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * .04,
                      vertical: w * .02,
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Material(
                          elevation: 2,
                          borderRadius: BorderRadius.circular(w * .04),
                          child: Container(
                            padding: EdgeInsets.all(w * .04),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(w * .04),
                              color: Colors.white,
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: w * .05,
                                  backgroundImage: AssetImage(
                                    "assets/images/fvrtHome.png",
                                  ),
                                ),
                                SizedBox(width: w * .04),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        text: item.label ?? "No name",
                                        textColor: ColorsList.titleTextColor,
                                        textFontSize: w * .045,
                                        textFontWeight: FontWeight.w600,
                                      ),
                                      SizedBox(height: w * .01),
                                      CustomText(
                                        text: item.fullAddress ?? "",
                                        textColor: ColorsList.subtitleTextColor,
                                        textFontSize: w * .035,
                                        textFontWeight: FontWeight.w400,
                                      ),
                                    ],
                                  ),
                                ),
                                Obx(
                                      () => GestureDetector(
                                    onTap: () async {
                                      // Already disliked → do nothing
                                      if (!likeController.isLiked(item.sId!)) return;

                                      // Update UI + call API
                                      await likeController.dislike(item.sId!);

                                      // Refresh favourites list after delete
                                      favoritesDataController.getfavourites();
                                    },
                                    child: Icon(
                                      likeController.isLiked(item.sId!)
                                          ? Icons.favorite          // ❤️ default
                                          : Icons.favorite_border,  // 🤍 after dislike
                                      color: ColorsList.mainAppColor,
                                      size: w * .06,
                                    ),
                                  ),
                                )





                              ],
                            ),
                          ),
                        ),


                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
