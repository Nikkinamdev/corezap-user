import 'package:flutter/material.dart';

import '../colors/colors_list.dart';
import 'custom_text.dart';
import 'with_animations/custom_font.dart';

class CustomNextButton extends StatelessWidget {
  final VoidCallback onTap;
  const CustomNextButton({super.key,required this.onTap});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return SizedBox(
      width: w*.32,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsList.mainButtonColor,
          padding: EdgeInsets.zero,
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            Padding(
              padding:  EdgeInsets.only(left: w*.05),
              child: AppFonts.textPoppins(
                context,
                "Next",
                w * .04,
                FontWeight.bold,
                ColorsList.textBlackColor,
                TextAlign.center,
                TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding:  EdgeInsets.only(left: w*.01,right: w*.02),
              child: SizedBox(
                width: w * .06,
                height: w * .06,
                child: Image.asset("assets/images/next_arrow.png"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
