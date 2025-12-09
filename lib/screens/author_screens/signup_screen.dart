import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:indrive/apis/auth.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/author_screens/enter_otp_screen.dart';
import 'package:indrive/screens/author_screens/signup_details_screen.dart';
import 'package:indrive/screens/profile_screens/terms_condition.dart';
import 'package:indrive/utilities/bottomnavbar/custom_bottom_nav_bar.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/custom_textfields/custom_textfield.dart';
import 'package:indrive/utilities/with_animations/form_field.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  Auth authController = Get.put(Auth());
  Controllers checkBoxController = Get.put(Controllers());
  TextEditingController numberController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkBoxController.checkBox.value = false;
    numberController.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      //   backgroundColor: ColorsList.scaffoldColor,
      resizeToAvoidBottomInset: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Container(
                  color: ColorsList.scaffoldColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: w * .1),
                      SizedBox(
                            width: double.infinity,
                            child: Image.asset("assets/images/signupImage.png"),
                          )
                          .animate()
                          .fade(duration: 1000.ms, curve: Curves.easeInOut)
                          .scale(
                            begin: const Offset(0.95, 0.95),
                            end: const Offset(1, 1),
                          ),
                      SizedBox(height: w * .05),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * .03),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppFonts.textPoppins(
                                  context,
                                  "Welcome",
                                  w * .062,
                                  FontWeight.w600,
                                  ColorsList.titleTextColor,
                                  TextAlign.start,
                                  TextOverflow.ellipsis,
                                )
                                .animate()
                                .fade(
                                  duration: 1000.ms,
                                  curve: Curves.easeInOut,
                                )
                                .scale(
                                  begin: const Offset(0.95, 0.95),
                                  end: const Offset(1, 1),
                                ),
                            SizedBox(height: w * .01),
                            AppFonts.textPoppins(
                                  context,
                                  "Let's get stared! Enter your phone number to create your Indrive account.",
                                  w * .044,
                                  FontWeight.w400,
                                  ColorsList.subtitleTextColor,
                                  TextAlign.start,
                                  TextOverflow.ellipsis,
                                  maxLines: 2,
                                )
                                .animate()
                                .fade(
                                  duration: 1000.ms,
                                  curve: Curves.easeInOut,
                                )
                                .scale(
                                  begin: const Offset(0.95, 0.95),
                                  end: const Offset(1, 1),
                                ),
                            SizedBox(height: w * .02),
                            AppFonts.textPoppins(
                              context,
                              "Phone Number",
                              w * .039,
                              FontWeight.w400,
                              ColorsList.titleTextColor,
                              TextAlign.start,
                              TextOverflow.ellipsis,
                            ),
                            SizedBox(height: w * .01),
                            // CustomTextfield(
                            //   hintText: "Enter here",
                            //   keyboardType: TextInputType.number,
                            // ),
                            // AppFormFields.custTextFormOther(
                            //   context: context,
                            //   hintText: "Enter here",
                            //   controller: numberController,
                            //   keyboardType: TextInputType.numberWithOptions(),
                            //   maxLength: 10,
                            // ),
                            //new
                            Form(
                              key: _formKey,
                              child: AppFormFields.custTextFormOther(
                                context: context,
                                hintText: "Enter here",
                                controller: numberController,
                                keyboardType: TextInputType.numberWithOptions(),
                                maxLength: 10,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your phone number';
                                  } else if (value.length < 10) {
                                    return 'Phone number must be 10 digits';
                                  }
                                  return null;
                                },
                              ),
                            ),

                            SizedBox(height: w * .02),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Obx(
                                  () => GestureDetector(
                                    onTap: () {
                                      if (checkBoxController.checkBox.value) {
                                        checkBoxController.checkBox.value =
                                            false;
                                      } else {
                                        checkBoxController.checkBox.value =
                                            true;
                                      }

                                      // checkBoxController.checkBoxUpdate(
                                      //   checkBoxController.checkBox,
                                      // );
                                    },
                                    child: Container(
                                      width: w * .04,
                                      height: w * .04,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          w * .01,
                                        ),
                                        border: Border.all(
                                          color: ColorsList.mainButtonColor,
                                          width: w * .005,
                                        ),
                                        color:
                                            checkBoxController.checkBox.value ==
                                                true
                                            ? ColorsList.mainButtonColor
                                            : Colors.white,
                                      ),
                                      child:
                                          checkBoxController.checkBox.value ==
                                              true
                                          ? Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: w * .03,
                                            )
                                          : Text(""),
                                    ),
                                  ),
                                ),
                                SizedBox(width: w * .01),
                                AppFonts.textPoppins(
                                  context,
                                  "I agree to Indrive",
                                  w * .039,
                                  FontWeight.w400,
                                  ColorsList.titleTextColor,
                                  TextAlign.start,
                                  TextOverflow.ellipsis,
                                ),
                                SizedBox(width: w * .01),
                                Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () {
                                      // Navigate to Terms Screen
                                      CustomNavigation.push(
                                        context,
                                        TermsCondition(),
                                      );
                                    },
                                    child: AppFonts.textPoppins(
                                      context,
                                      "Terms & Conditions.",
                                      w * .039,
                                      FontWeight.w500,
                                      ColorsList.mainButtonColor,
                                      TextAlign.start,
                                      TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: w * .06),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppFonts.textPoppins(
                                    context,
                                    "Don't have an account?",
                                    w * .04,
                                    FontWeight.w400,
                                    ColorsList.titleTextColor,
                                    TextAlign.start,
                                    TextOverflow.ellipsis,
                                  ),
                                  SizedBox(width: w * .01),
                                  InkWell(
                                    onTap: () {
                                      CustomNavigation.push(
                                        context,
                                        SignupDetailsScreen(),
                                      );
                                    },
                                    child: AppFonts.textPoppins(
                                      context,
                                      "Sign up",
                                      w * .04,
                                      FontWeight.w400,
                                      ColorsList.linksTextColor,
                                      TextAlign.start,
                                      TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: w * .02),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: ColorsList.dividerColor,
                                      thickness: 1,
                                      endIndent: 10,
                                    ),
                                  ),
                                  AppFonts.textPoppins(
                                    context,
                                    "Or",
                                    14.0,
                                    FontWeight.w400,
                                    ColorsList.titleTextColor,
                                    TextAlign.center,
                                    TextOverflow.ellipsis,
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: ColorsList.dividerColor,
                                      thickness: 1,
                                      indent: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: w * .02,
                                vertical: w * .03,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: w * .41,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Color.fromRGBO(239, 240, 246, 1),
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        w * .02,
                                      ),
                                    ),
                                    child: Buttons(
                                      buttonColor: Colors.white,
                                      //   buttonWidth: w * .1,
                                      onTap: () {
                                        CustomNavigator.push(
                                          context,
                                          CustomBottomNavBar(),
                                        );
                                      },
                                      imageBeforeText: SizedBox(
                                        width: w * .05,
                                        height: w * .05,
                                        child: Image.asset(
                                          "assets/images/googleIcon.png",
                                        ),
                                      ),
                                      buttonText: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(width: w * .01),
                                          AppFonts.textPoppins(
                                            context,
                                            "Google",
                                            w * .04,
                                            FontWeight.w600,
                                            ColorsList.titleTextColor,
                                            TextAlign.start,
                                            TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  Container(
                                    width: w * .41,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Color.fromRGBO(239, 240, 246, 1),
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        w * .02,
                                      ),
                                    ),
                                    child: Buttons(
                                      buttonColor: Colors.white,
                                      // buttonWidth: w * .1,
                                      onTap: () {},
                                      imageBeforeText: SizedBox(
                                        width: w * .05,
                                        height: w * .05,
                                        child: Image.asset(
                                          "assets/images/fbIcon.png",
                                        ),
                                      ),
                                      buttonText: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(width: w * .01),
                                          AppFonts.textPoppins(
                                            context,
                                            "Facebook",
                                            w * .04,
                                            FontWeight.w600,
                                            ColorsList.titleTextColor,
                                            TextAlign.start,
                                            TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Obx(
                            //   () => CustomText(
                            //     text: authController.userExist.value.toString(),
                            //   ),
                            // ),
                            SizedBox(height: w * .05),

                            Obx(
                              () =>
                                  AppButtons.solid(
                                        context: context,
                                        width: w,
                                        isLoading: authController.loading.value,
                                        text: "Generate OTP",

                                        onClicked: () async {
                                          //  Validate form first
                                          if (_formKey.currentState!
                                              .validate()) {
                                            //  Check if checkbox (terms & conditions) is ticked
                                            if (!checkBoxController
                                                .checkBox
                                                .value) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Please agree to Terms & Conditions",
                                                  ),
                                                ),
                                              );
                                              return;
                                            }

                                            //  Proceed with API calls
                                            authController.loading.value = true;
                                            authController.userExist.value =
                                                false;

                                            await authController.userExistApi(
                                              numberController.text.toString(),
                                            );

                                            if (authController
                                                .userExist
                                                .value) {
                                              print("user exist");
                                              await authController.sendOtpApi();
                                              if (authController
                                                  .sendOtpSuccessfully
                                                  .value) {
                                                CustomNavigator.push(
                                                  context,
                                                  EnterOtpScreen(),
                                                  transition:
                                                      TransitionType.slideLeft,
                                                );
                                              } else {
                                                print(
                                                  "User exists but OTP not sent",
                                                );
                                              }
                                            } else {
                                              CustomNavigator.push(
                                                context,
                                                SignupDetailsScreen(),
                                                transition:
                                                    TransitionType.slideLeft,
                                              );
                                            }

                                            authController.loading.value =
                                                false;
                                          } else {
                                            // If not valid
                                            print(" Form not valid!");
                                          }
                                        },
                                      )
                                      .animate()
                                      .fade(
                                        duration: 1000.ms,
                                        curve: Curves.easeInOut,
                                      )
                                      .scale(
                                        begin: const Offset(0.95, 0.95),
                                        end: const Offset(1, 1),
                                      ),
                            ),

                            // new?
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
