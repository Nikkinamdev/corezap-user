import 'package:flutter/material.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';

class CustomMenuItemButton extends StatelessWidget {
  final String title;
  final String imagePath;
  final IconData trailingIcon;
  final VoidCallback onTap;

  const CustomMenuItemButton({
    super.key,
    required this.title,
    required this.imagePath,
    required this.trailingIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: w * 0.02, horizontal: w * 0.04),
        padding: EdgeInsets.symmetric(vertical: w * 0.03, horizontal: w * 0.04),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(w * 0.03),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            //  Image on left
            CustomImages.images(imagePath, w * .04, w * .04),
            SizedBox(width: w * 0.04),

            //Title
            AppFonts.textPoppins(
              context,
              title,
              w * .04,
              FontWeight.w500,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.ellipsis,
            ),
            Spacer(),
            Icon(trailingIcon, color: Colors.redAccent, size: w * 0.06),
          ],
        ),
      ),
    );
  }
}
