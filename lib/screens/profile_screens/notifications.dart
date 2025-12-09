import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';

import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        titleSpacing: w * .03,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                CustomNavigation.pop(context);
              },
              child: Icon(
                Icons.arrow_back,
                size: w * .07,
                color: ColorsList.iconColor,
              ),
            ),
            SizedBox(width: w * .025),
            AppFonts.textPoppins(
              context,
              "Notifications",
              w * .05,
              FontWeight.w500,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.visible,
            ),
          ],
        ),
      ),
    );
  }
}
