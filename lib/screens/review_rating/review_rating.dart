import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';

class ReviewRating extends StatefulWidget {
  const ReviewRating({super.key});

  @override
  State<ReviewRating> createState() => _ReviewRatingState();
}

class _ReviewRatingState extends State<ReviewRating> {
  final Controllers ratingController = Get.find<Controllers>();
  // Controllers cancelRideController = Get.find<Controllers>();

  List iconList = [
    "assets/icons/excellentRide.png",
    "assets/icons/goodRide.png",
    "assets/icons/averageRide.png",
    "assets/icons/poorRide.png",
    "assets/icons/verybadRide.png",
  ];
  List cancelReasonList = [
    "Excellent – Smooth, safe & comfortable",
    "Good – Minor issues but overall fine",
    "Average – Okay but can be improved",
    "Poor – Driver/vehicle/timeliness not good",
    "Very bad – unsafe, or overpriced",
  ];
  String imagePath = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ratingController.selectedStars.value = 0;
    ratingController.rideExperiencesIndex.value = -1;
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        titleSpacing: w * .035,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                CustomNavigation.pop(context);
              },
              child: CustomImages.images(
                "assets/icons/reviewIcon.png",
                w * .05,
                w * .05,
              ),
            ),
            SizedBox(width: w * .02),
            CustomText(
              text: "Review & Rating",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .042,
              textFontWeight: FontWeight.w500,
            ),
            Spacer(),
            Buttons(
              buttonWidth: w * .15,
              buttonHeight: w * .07,
              borderRadius: w * .05,
              buttonColor: Colors.grey.shade200,
              // borderColor: ColorsList.mainBlurLightColor,
              onTap: () {
                //? navigation bottom sheet
                //  CustomNavigation.push(context, ReviewRating());
              },
              buttonText: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .005,
                  vertical: w * .01,
                ),
                child: CustomText(
                  text: "Skip", // 1,2,3,4
                  textColor: ColorsList.titleTextColor,
                  textFontSize: w * .03,
                  textFontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .03, vertical: w * .03),
        child: SingleChildScrollView(
          child: Column(
            //  crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),

                  boxShadow: [
                    BoxShadow(
                      blurRadius: 1,
                      spreadRadius: 0.5,
                      color: Colors.grey.shade200,
                    ),
                  ],
                  color: ColorsList.scaffoldColor,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .02,
                    vertical: w * .02,
                  ),
                  child: Column(
                    children: [
                      Row(
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          CircleAvatar(
                            radius: w * .07,
                            backgroundColor: Colors.grey.shade300,
                            backgroundImage:
                                imagePath != null && imagePath.isNotEmpty
                                ? AssetImage(
                                    imagePath,
                                  ) //  NetworkImage(imageUrl)
                                : null,
                            child: (imagePath == null || imagePath.isEmpty)
                                ? Icon(
                                    Icons.person,
                                    size: w * .08,
                                    color: Colors.grey.shade700,
                                  )
                                : null,
                          ),
                          SizedBox(width: w * .02),
                          CustomText(
                            text: "Amaan Shaikh", // 1,2,3,4
                            textColor: ColorsList.titleTextColor,
                            textFontSize: w * .046,
                            textFontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: w * .03),
                        child: Obx(
                          () => RatingBar.builder(
                            initialRating: ratingController.selectedStars.value
                                .toDouble(),
                            minRating: 0,
                            direction: Axis.horizontal,
                            allowHalfRating: false,
                            itemCount: 5,
                            itemSize: w * .125,
                            unratedColor:
                                Colors.grey.shade400, // thin border wala look
                            itemBuilder: (context, _) =>
                                Icon(Icons.star, color: Colors.amber),
                            onRatingUpdate: (rating) {
                              ratingController.selectedStars.value = rating
                                  .toInt();
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: w * .03),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomText(
                    text: "1.",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .045,
                    textFontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: w * .01),
                  SizedBox(
                    width: w * .8,
                    //color: Colors.amber,
                    child: CustomText(
                      text:
                          "How would you describe your ride experience today?",
                      textColor: ColorsList.titleTextColor,
                      textFontSize: w * .045,
                      textFontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Obx(
                () => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .01),
                      child: GestureDetector(
                        onTap: () {
                          ratingController.rideExperiencesIndex.value = index;
                        },
                        child: Container(
                          height: w * .12,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: ColorsList.dividerDefaultColor,
                            ),
                            color:
                                ratingController.rideExperiencesIndex.value ==
                                    index
                                ? ColorsList.mainAppColor
                                : ColorsList.scaffoldColor,
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * .02,
                              //   vertical: w * .02,
                            ),
                            child: Row(
                              children: [
                                CustomImages.images(
                                  iconList[index],
                                  w * .045,
                                  w * .045,
                                  color:
                                      ratingController
                                              .rideExperiencesIndex
                                              .value ==
                                          index
                                      ? ColorsList.mainButtonTextColor
                                      : null,
                                ),
                                SizedBox(width: w * .015),
                                CustomText(
                                  text: cancelReasonList[index],
                                  textColor:
                                      ratingController
                                              .rideExperiencesIndex
                                              .value ==
                                          index
                                      ? ColorsList.mainButtonTextColor
                                      : ColorsList.titleTextColor,
                                  textFontSize: w * .04,
                                  textFontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: w * .02),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomText(
                    text: ".  ",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .045,
                    textFontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: w * .01),
                  CustomText(
                    text: "Tell us about your experience…",
                    textColor: ColorsList.titleTextColor,
                    textFontSize: w * .045,
                    textFontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: w * .02),
              //? comment textfield-------------
              TextField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Write a comment....",
                  hintStyle: const TextStyle(
                    color: Colors.grey, // placeholder text color
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: w * .03,
                    vertical: w * .03,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8), // rounded corners
                    borderSide: BorderSide(
                      color: Colors.grey, // border color
                      width: 1.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey, width: 1.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: ColorsList.mainAppColor, // highlight when focused
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              SizedBox(height: w * .06),
              Obx(
                () => Buttons(
                  buttonHeight: w * .1,
                  borderColor: ColorsList.mainAppColor,
                  buttonColor: ratingController.rideExperiencesIndex.value >= 0
                      ? ColorsList.mainButtonColor
                      : ColorsList.scaffoldColor,
                  borderRadius: w * .1,
                  onTap: () {
                    //  ratingController
                    //                           .rideExperiencesIndex
                    //                           .value >= 0
                    //         ? CustomNavigation.push(context, RideCompleted())
                    //         : null;
                  },
                  buttonText: CustomText(
                    text: "Submit",
                    textColor: ratingController.rideExperiencesIndex.value >= 0
                        ? ColorsList.mainButtonTextColor
                        : ColorsList.mainAppColor,
                    textFontSize: w * .042,
                    textFontWeight: FontWeight.w400,
                    // maxLines: 1,
                    // overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
