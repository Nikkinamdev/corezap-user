import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/screens/author_screens/signup_screen.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: w * 1.2,
            child: Image.asset("assets/images/get_started.png"),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: w * .03,
              vertical: w * .08,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppFonts.textPoppins(
                      context,
                      "Making your drive best is our responsibility",
                      w * .087,
                      FontWeight.w500,
                      ColorsList.titleTextColor,
                      TextAlign.start,
                      TextOverflow.ellipsis,
                      maxLines: 3,
                    )
                    .animate()
                    .fade(duration: 1000.ms, curve: Curves.easeInOut)
                    .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                    ),
                AppFonts.textPoppins(
                      context,
                      "We take the wheel for your Comfort.",
                      w * .042,
                      FontWeight.w400,
                      ColorsList.subtitleTextColor,
                      TextAlign.start,
                      TextOverflow.ellipsis,
                    )
                    .animate()
                    .fade(duration: 1000.ms, curve: Curves.easeInOut)
                    .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                    ),
                SizedBox(height: w * .15),

                AppButtons.solid(
                      context: context,
                      width: w,
                      text: "Get Started",
                      onClicked: () {
                        CustomNavigator.push(
                          context,
                          SignupScreen(),
                          transition: TransitionType.slideLeft,
                        );
                      },
                      suffixIcon: SizedBox(
                        width: w * .07,
                        height: w * .07,
                        child: Image.asset("assets/images/arrow_right.png"),
                      ),
                    )
                    .animate()
                    .fade(duration: 1000.ms, curve: Curves.easeInOut)
                    .scale(
                      begin: const Offset(0.95, 0.95),
                      end: const Offset(1, 1),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
