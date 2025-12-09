import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

class AddOfferCodeScreen extends StatelessWidget {
  const AddOfferCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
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
              child: Icon(
                Icons.arrow_back,
                size: w * .07,
                color: ColorsList.iconColor,
              ),
            ),
            SizedBox(width: w * .035),
            AppFonts.textPoppins(
              context,
              "Add Offer Code",
              w * .05,
              FontWeight.w500,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.visible,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * 0.04),
        child: Column(
          children: [
            SizedBox(height: h * 0.02),
            TextField(
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "Add new code",
                hintStyle: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontSize: w * .045,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Spacer(),
            Buttons(
              buttonColor: Colors.grey.shade300,
              onTap: () {},
              buttonText: AppFonts.textPoppins(
                context,
                "Continue",
                w * .05,
                FontWeight.w500,
                ColorsList.textfieldBorderColor,
                TextAlign.center,
                TextOverflow.visible,
              ),
            ),
            SizedBox(height: w * .1),
          ],
        ),
      ),
    );
  }
}
