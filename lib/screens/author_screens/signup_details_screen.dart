import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:indrive/apis/auth.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/author_screens/enter_otp_screen.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/custom_textfields/custom_textfield.dart';
import 'package:indrive/utilities/with_animations/form_field.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

class SignupDetailsScreen extends StatefulWidget {
  const SignupDetailsScreen({super.key});

  @override
  State<SignupDetailsScreen> createState() => _SignupDetailsScreenState();
}

class _SignupDetailsScreenState extends State<SignupDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  Auth authController = Get.find<Auth>();
  Controllers checkBoxController = Get.put(Controllers());
  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController referCodeController = TextEditingController();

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
                      ),
                      SizedBox(height: w * .05),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * .03),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppFonts.textPoppins(
                                context,
                                "Join Indrive Today",
                                w * .062,
                                FontWeight.w600,
                                ColorsList.titleTextColor,
                                TextAlign.start,
                                TextOverflow.ellipsis,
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
                              ),
                              SizedBox(height: w * .02),
                              AppFonts.textPoppins(
                                context,
                                "Name",
                                w * .039,
                                FontWeight.w400,
                                ColorsList.titleTextColor,
                                TextAlign.start,
                                TextOverflow.ellipsis,
                              ),

                              SizedBox(height: w * .01),
                              // AppFormFields.custTextFormOther(
                              //   context: context,
                              //   hintText: "Enter here",
                              //   controller: nameController,
                              //   keyboardType: TextInputType.text,
                              // ),
                              //new
                              AppFormFields.custTextFormOther(
                                context: context,
                                hintText: "Enter here",
                                controller: nameController,
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Name is required";
                                  }
                                  return null;
                                },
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
                              // AppFormFields.custTextFormOther(
                              //   context: context,
                              //   hintText: "Enter here",
                              //   controller: numberController,
                              //   keyboardType: TextInputType.numberWithOptions(),
                              //   maxLength: 10,
                              // ),
                              //new
                              AppFormFields.custTextFormOther(
                                context: context,
                                hintText: "Enter here",
                                controller: numberController,
                                keyboardType: TextInputType.numberWithOptions(),
                                maxLength: 10,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Phone number is required";
                                  } else if (value.trim().length != 10) {
                                    return "Enter a valid 10-digit number";
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(height: w * .02),
                              AppFonts.textPoppins(
                                context,
                                "Email",
                                w * .039,
                                FontWeight.w400,
                                ColorsList.titleTextColor,
                                TextAlign.start,
                                TextOverflow.ellipsis,
                              ),

                              SizedBox(height: w * .01),
                              // AppFormFields.custTextFormOther(
                              //   context: context,
                              //   hintText: "Enter here",
                              //   controller: emailController,
                              //   keyboardType: TextInputType.emailAddress,
                              //   // maxLength: 10,
                              // ),
                              //new
                              AppFormFields.custTextFormOther(
                                context: context,
                                hintText: "Enter here",
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Email is required";
                                  } else if (!value.contains("@")) {
                                    return "Enter a valid email";
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(height: w * .02),
                              AppFonts.textPoppins(
                                context,
                                "Referral Code",
                                w * .039,
                                FontWeight.w400,
                                ColorsList.titleTextColor,
                                TextAlign.start,
                                TextOverflow.ellipsis,
                              ),

                              SizedBox(height: w * .01),
                              AppFormFields.custTextFormOther(
                                context: context,
                                hintText: "Enter here",
                                controller: referCodeController,
                                keyboardType: TextInputType.visiblePassword,
                                maxLength: 10,
                              ),

                              SizedBox(height: w * .08),

                              Obx(
                                () =>
                                    AppButtons.solid(
                                          context: context,
                                          width: w,
                                          isLoading:
                                              authController.loading.value,
                                          // isLoading: authController.loading.value,
                                          text: "Sign Up",
                                          // onClicked: () async {
                                          //   authController.loading.value = true;
                                          //   await authController.registerUserApi(
                                          //     numberController.text.toString(),
                                          //     nameController.text.toString(),
                                          //     emailController.text.toString(),
                                          //   );
                                          //   if (authController
                                          //       .sendOtpSuccessfully
                                          //       .value) {
                                          //     CustomNavigator.push(
                                          //       context,
                                          //       EnterOtpScreen(),
                                          //     );
                                          //   } else {
                                          //     print("otp not send ");
                                          //   }
                                          //   authController.loading.value =
                                          //       false; // optional: stop loading after navigation
                                          //   // Future.delayed(
                                          //   //   const Duration(seconds: 2),
                                          //   //   () {
                                          //   //     CustomNavigator.push(
                                          //   //       context,
                                          //   //       EnterOtpScreen(),
                                          //   //     );

                                          //   //   },
                                          //   // );
                                          // },
                                          //new
                                          onClicked: () async {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              authController.loading.value =
                                                  true;
                                              await authController
                                                  .registerUserApi(
                                                    numberController.text
                                                        .trim(),
                                                    nameController.text.trim(),
                                                    emailController.text.trim(),
                                                  );
                                              if (authController
                                                  .sendOtpSuccessfully
                                                  .value) {
                                                CustomNavigator.push(
                                                  context,
                                                  EnterOtpScreen(),
                                                );
                                              } else {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      "OTP not sent. Please try again.",
                                                    ),
                                                  ),
                                                );
                                              }
                                              authController.loading.value =
                                                  false;
                                            } else {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "Please fill all required fields properly.",
                                                  ),
                                                ),
                                              );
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
                              SizedBox(height: w * .08),
                            ],
                          ),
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
