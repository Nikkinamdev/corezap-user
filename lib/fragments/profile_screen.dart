import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/apis/auth.dart';
import 'package:indrive/apis/urls.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/screens/profile_screens/edit_profile.dart';
import 'package:indrive/screens/profile_screens/help_related_screens/help_screen.dart';
import 'package:indrive/screens/profile_screens/notifications.dart';
import 'package:indrive/screens/profile_screens/privacy_policy.dart';
import 'package:indrive/screens/profile_screens/profile_payment_screen.dart';
import 'package:indrive/screens/profile_screens/refer_earn_screen.dart';
import 'package:indrive/screens/profile_screens/safety_screen.dart';
import 'package:indrive/screens/profile_screens/terms_condition.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/my_app_bar/my_app_bar.dart';
import 'package:indrive/utilities/popup_screens/popup_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Auth authController = Get.find<Auth>();
  String imagePath = "assets/images/profilePicture.png";
  List firstImagePathList = [
    "assets/icons/paymentProfileIcon.png",
    "assets/icons/safetyProfileIcon.png",
    "assets/icons/referProfileIcon.png",
    "assets/icons/notificatiosProfileIcon.png",
  ];
  List firstScreens = [
    ProfilePaymentScreen(),
    SafetyScreen(),
    ReferEarnScreen(),
    Notifications(),
  ];
  //? help-screens
  List secondScreens = [HelpScreen(), TermsCondition(), PrivacyPolicy()];
  List secondImagePathList = [
    "assets/icons/helpProfileIcon.png",
    "assets/icons/termsProfileIcon.png",
    "assets/icons/privactProfileIcon.png",
  ];
  List firstTitleList = ["Payment", "Safety", "Refer & Earn", "Notifications"];
  List secondTitleList = ["Help", "Terms & Conditions", "Privacy Policy"];

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        // appbarbackgroundColor: ColorsList.scaffoldColor,
        // leadingWidget: Padding(
        //   padding: EdgeInsets.symmetric(horizontal: w * .04),
        backgroundColor: AppColors.white,
        automaticallyImplyLeading: false,
        title: Center(
          child: AppFonts.textPoppins(
            context,
            "Profile",
            w * .055,
            FontWeight.w500,
            ColorsList.titleTextColor,
            TextAlign.start,
            TextOverflow.ellipsis,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .02),
          child: Column(
            children: [
              SizedBox(height: w * .03),
              Obx(
                () => Card(
                  elevation: 1,
                  color: ColorsList.scaffoldColor,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: w * .04,
                          vertical: w * .02,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Obx(() {
                              final networkImage = authController
                                  .userImage
                                  .value; // API se milne wali image

                              return CircleAvatar(
                                radius: w * .07,
                                backgroundColor: Colors.grey.shade300,
                                backgroundImage: networkImage.isNotEmpty
                                    ? NetworkImage(networkImage)
                                    : null, // agar API image available hai to dikhayega
                                child: networkImage.isEmpty
                                    ? ClipOval(
                                        child: Image.asset(
                                          imagePath, // default local asset (placeholder)
                                          fit: BoxFit.cover,
                                          width: w * .14,
                                          height: w * .14,
                                        ),
                                      )
                                    : null,
                              );
                            }),

                            //new
                            // Obx(
                            //   () => CircleAvatar(
                            //     radius: w * .07,
                            //     backgroundColor: Colors.grey.shade300,
                            //     backgroundImage:
                            //         authController
                            //             .profileImageUrl
                            //             .value
                            //             .isNotEmpty
                            //         ? NetworkImage(
                            //             authController.profileImageUrl.value
                            //                 .toString(),
                            //           )
                            //         : null,
                            //     child:
                            //         authController.profileImageUrl.value.isEmpty
                            //         ? ClipOval(
                            //             child: Image.asset(
                            //               imagePath, // default asset
                            //               fit: BoxFit.cover,
                            //               width: w * .14,
                            //               height: w * .14,
                            //             ),
                            //           )
                            //         : null,
                            //   ),
                            // ),
                            SizedBox(width: w * .02),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Obx(
                                  () => AppFonts.textPoppins(
                                    context,
                                    authController.userName.value == ""
                                        ? "User"
                                        : authController.userName.value,
                                    w * .065,
                                    FontWeight.w500,
                                    ColorsList.titleTextColor,
                                    TextAlign.start,
                                    TextOverflow.ellipsis,
                                  ),
                                ),
                                AppFonts.textPoppins(
                                  context,
                                  authController.phoneNumber.value == ""
                                      ? "+91 ${1234567890}"
                                      : "+91 ${authController.phoneNumber.value}",
                                  w * .04,
                                  FontWeight.w400,
                                  ColorsList.subtitleTextColor,
                                  TextAlign.start,
                                  TextOverflow.ellipsis,
                                ),
                                SizedBox(height: w * .01),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Divider(color: ColorsList.textfieldBorderColorSe),
                      GestureDetector(
                        onTap: () {
                          CustomNavigation.push(context, EditProfile());
                        },
                        child: customMenuItemsButton(
                          "assets/icons/editProfile.png",
                          "Edit",
                        ),
                      ),
                      SizedBox(height: w * .02),
                    ],
                  ),
                ),
              ),
              //?first list of profile menu buttons
              SizedBox(height: w * .02),
              Card(
                elevation: 1,
                color: ColorsList.scaffoldColor,
                child: Column(
                  children: List.generate(4, (index) {
                    return Column(
                      children: [
                        index == 0
                            ? SizedBox(height: w * .02)
                            : SizedBox.shrink(),
                        GestureDetector(
                          onTap: () {
                            CustomNavigation.push(context, firstScreens[index]);
                          },
                          child: customMenuItemsButton(
                            firstImagePathList[index],
                            firstTitleList[index],

                            //? navigate screen=======================
                          ),
                        ),
                        index < 3
                            ? Divider(
                                indent: w * .13,
                                color: ColorsList.textfieldBorderColorSe,
                              )
                            : SizedBox.shrink(),
                        index == 3
                            ? SizedBox(height: w * .02)
                            : SizedBox.shrink(),
                      ],
                    );
                  }),
                ),
              ),
              SizedBox(height: w * .02),
              //?second list of profile menu buttons
              Card(
                elevation: 1,
                color: ColorsList.scaffoldColor,
                child: Column(
                  children: List.generate(3, (index) {
                    return Column(
                      children: [
                        index == 0
                            ? SizedBox(height: w * .02)
                            : SizedBox.shrink(),
                        GestureDetector(
                          onTap: () {
                            CustomNavigation.push(
                              context,
                              secondScreens[index],
                            );
                          },
                          child: customMenuItemsButton(
                            secondImagePathList[index],
                            secondTitleList[index],
                          ),
                        ),
                        index < 2
                            ? Divider(
                                indent: w * .13,
                                color: ColorsList.textfieldBorderColorSe,
                              )
                            : SizedBox.shrink(),
                        index == 2
                            ? SizedBox(height: w * .02)
                            : SizedBox.shrink(),
                      ],
                    );
                  }),
                ),
              ),
              SizedBox(height: w * .02),
              GestureDetector(
                onTap: () {
                  PopupScreen().logout(context);
                },
                child: Card(
                  elevation: 1,
                  color: ColorsList.scaffoldColor,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: w * .04,
                      vertical: w * .04,
                    ),
                    child: Row(
                      children: [
                        //  Image on left
                        CustomImages.images(
                          "assets/icons/logoutIcon.png",
                          w * .06,
                          w * .06,
                        ),
                        SizedBox(width: w * 0.02),

                        //Title
                        AppFonts.textPoppins(
                          context,
                          "Logout",
                          w * .04,
                          FontWeight.w500,
                          ColorsList.redColor,
                          TextAlign.start,
                          TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: w * .03),
            ],
          ),
        ),
      ),
    );
  }

  Widget customMenuItemsButton(
    String imagePath,
    String title,
    //  Widget navigateScreen,
  ) {
    double w = MediaQuery.of(context).size.width;
    return Container(
      color: ColorsList.scaffoldColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * .04, vertical: w * .012),
        child: Row(
          children: [
            //  Image on left
            CustomImages.images(imagePath, w * .07, w * .07),
            SizedBox(width: w * 0.02),

            //Title
            AppFonts.textPoppins(
              context,
              title,
              w * .04,
              FontWeight.w400,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.ellipsis,
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: ColorsList.subtitleTextColor,
              size: w * 0.04,
            ),
          ],
        ),
      ),
    );
  }
}
