import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/screens/author_screens/get_started_screen.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

import '../apis/auth.dart';
import '../utilities/bottomnavbar/custom_bottom_nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  final Auth auth = Get.find<Auth>();

  void initState() {
    //move to next screen after 3 seconds
    // Future.delayed(Duration(seconds: 3), () {
    //
    // });
    _loadData();
    super.initState();
  }

  Future<void> _loadData() async {
    // Load driver profile
    print("authloginnnnnnnnnnn${auth.isLoggedIn.value}");
    // Delay not needed unless you want animation
    await Future.delayed(Duration(seconds: 2));

    // Check login state
    await auth.checkLoginStatus();

    if (!mounted) return;

    if (auth.isLoggedIn.value) {
      print("authloginnnnnnnnnnn${auth.isLoggedIn.value}");
      CustomNavigator.pushReplacement(context, CustomBottomNavBar());
    } else {
      CustomNavigator.pushReplacement(context, GetStartedScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //image1
          Image(
            image: AssetImage('assets/icons/Logo.png'),
            width: w * .400,
            height: w * .200,
          ),

          //image2
          Image(image: AssetImage('assets/images/splash1.png'), width: w),

          //some space
          SizedBox(height: w * .05),

          //text1
          AppFonts.textPoppins(
            context,
            "Welcome to Corezap",
            w * .06,
            FontWeight.w600,
            AppColors.black,
            TextAlign.center,
            TextOverflow.ellipsis,
            maxLines: 1,
          ),

          //text2
        ],
      ),
    );
  }
}
