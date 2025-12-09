//import 'package:cab_booking_app/colors/colors_list.dart';
import 'package:flutter/material.dart';

import '../colors/colors_list.dart';

class Buttons extends StatefulWidget {
  final VoidCallback onTap;
  final Color? buttonColor;
  final Widget buttonText;
  final Widget? imageAfterText;
  final Widget? imageBeforeText;
  final double? borderRadius;
  final double? buttonWidth;
  final double? buttonHeight;
  final Color? borderColor;

  const Buttons({
    super.key,
    required this.onTap,
    this.buttonColor,
    required this.buttonText,
    this.imageBeforeText,
    this.imageAfterText,
    this.borderRadius,
    this.buttonWidth,
    this.buttonHeight,
    this.borderColor,
  });

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: () {
        widget.onTap();
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        width: widget.buttonWidth ?? double.infinity,
        height: widget.buttonHeight ?? w * .13,
        decoration: BoxDecoration(
          color: widget.buttonColor ?? ColorsList.mainButtonColor,
          borderRadius: BorderRadius.circular(widget.borderRadius ?? w * .02),
          border: Border.all(color: widget.borderColor ?? Colors.transparent),
        ),
        child: Center(
          child: SizedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ?widget.imageBeforeText,
                SizedBox(width: w * .01),
                widget.buttonText,
                SizedBox(width: w * .01),
                ?widget.imageAfterText,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NavigateButton extends StatelessWidget {
  final Widget firstCustomWidget;
  final Widget secondCustomWidget;
  final VoidCallback onPressed;
  final Color? backGroundColor;
  const NavigateButton({
    super.key,
    this.backGroundColor,
    required this.firstCustomWidget,
    required this.secondCustomWidget,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: backGroundColor),
      onPressed: onPressed,
      child: Row(children: [firstCustomWidget, secondCustomWidget]),
    );
  }
}
