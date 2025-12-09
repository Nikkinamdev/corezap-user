import 'package:flutter/material.dart';

import '../colors/colors_list.dart';

class CustomBackButton extends StatelessWidget {
  final Color? buttonColor;
  final Widget? customWidget;
  const CustomBackButton({super.key,this.buttonColor,this.customWidget});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor ?? ColorsList.buttonBlurColor,
        padding: EdgeInsets.zero,
      ),
      onPressed: () {
        customWidget == null ?
        Navigator.pop(context) :
            null;
      },
      child: customWidget ?? SizedBox(
        width: w * .06,
        height: w * .06,
        child: Image.asset("assets/images/arrowLeft.png"),
      ),
    );
  }
}