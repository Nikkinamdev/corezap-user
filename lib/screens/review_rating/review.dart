import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/screens/review_rating/review_rating.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

class Review extends StatefulWidget {
  const Review({super.key});

  @override
  State<Review> createState() => _ReviewState();
}

class _ReviewState extends State<Review> {
  String imagePath = "";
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
            AppFonts.textPoppins(
              context,
              "Review & Rating",
              w * .042,
              FontWeight.w500,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.visible,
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
                CustomNavigation.push(context, ReviewRating());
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
                              ? AssetImage(imagePath) //  NetworkImage(imageUrl)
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Amaan Shaikh", // 1,2,3,4
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .046,
                              textFontWeight: FontWeight.w400,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: ColorsList.dividerColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w * .01,
                                  vertical: w * .002,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: "5.0", // 1,2,3,4
                                      textColor: ColorsList.titleTextColor,
                                      textFontSize: w * .025,
                                      textFontWeight: FontWeight.w400,
                                    ),
                                    SizedBox(width: w * .005),
                                    Icon(
                                      Icons.star_rate_rounded,
                                      color: Colors.amber,
                                      size: w * .03,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: w * .01),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .03),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: w * .125,
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: w * .03),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(8, (index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .02),
                      child: Container(
                        decoration: BoxDecoration(
                          color: ColorsList.scaffoldOffWhiteColor,
                          borderRadius: BorderRadius.circular(w * .02),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: w * .03,
                            vertical: w * .02,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: w * .05,
                                    backgroundColor: Colors.grey.shade300,
                                    backgroundImage:
                                        imagePath != null &&
                                            imagePath.isNotEmpty
                                        ? AssetImage(
                                            imagePath,
                                          ) //  NetworkImage(imageUrl)
                                        : null,
                                    child:
                                        (imagePath == null || imagePath.isEmpty)
                                        ? Icon(
                                            Icons.person,
                                            size: w * .065,
                                            color: Colors.grey.shade700,
                                          )
                                        : null,
                                  ),
                                  SizedBox(width: w * .02),
                                  SizedBox(
                                    width: w * .47,
                                    //  color: Colors.amber,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: "Jai Shaikh ", // 1,2,3,4
                                          textColor: ColorsList.titleTextColor,
                                          textFontSize: w * .042,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                        CustomText(
                                          text:
                                              "Driver was very polite and helpful",
                                          textColor:
                                              ColorsList.subtitleTextColor,
                                          textFontSize: w * .029,
                                          textFontWeight: FontWeight.w400,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: w * .01),
                                  SizedBox(
                                    width: w * .28,
                                    // color: Colors.red,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: List.generate(5, (index) {
                                            return Icon(
                                              Icons.star_rate_rounded,
                                              color: Colors.amber,
                                              size: w * .052,
                                            );
                                          }),
                                        ),
                                        CustomText(
                                          text: "Excellent ", // 1,2,3,4
                                          textColor:
                                              ColorsList.greenButtonColor,
                                          textFontSize: w * .029,
                                          textFontWeight: FontWeight.w400,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
