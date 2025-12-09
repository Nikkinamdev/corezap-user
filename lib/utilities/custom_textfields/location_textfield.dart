import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:google_fonts/google_fonts.dart';

import '../../colors/colors_list.dart';

class LocationTextfield extends StatefulWidget {
  final String preffixImage;
  final Widget suffixImage;
  final Color? backgroundColor;
  final String? hintText;
  final double? hintFontSize;
  final double? preffixhorizontalPadding;
  final double? preffixverticalPadding;
  final double? suffixhorizontalPadding;
  final double? suffixverticalPadding;
  final String? address;
  final VoidCallback onPressed;
  final String? additionalImage;

  const LocationTextfield({
    super.key,
    this.backgroundColor,
    this.hintText,
    this.additionalImage,
    required this.onPressed,
    this.preffixhorizontalPadding,
    this.preffixverticalPadding,
    this.suffixhorizontalPadding,
    this.suffixverticalPadding,
    required this.preffixImage,
    this.hintFontSize,
    required this.suffixImage,
    this.address,
  });

  @override
  State<LocationTextfield> createState() => _LocationTextfieldState();
}

class _LocationTextfieldState extends State<LocationTextfield> {
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: widget.onPressed,

      child: AbsorbPointer(
        // for work gesturedetector otherwise not;
        child: TextFormField(
          key: ValueKey(widget.address),
          initialValue: widget.address,
          // style: GoogleFonts.poppins(
          //   color: ColorsList.textColor,
          //   fontSize: w * 0.04,
          //   fontWeight: FontWeight.w500,
          // ),
          // readOnly: true,
          cursorColor: ColorsList.textColor,
          cursorWidth: 2.0,
          cursorHeight: w * 0.05,
          readOnly: true,
          decoration: InputDecoration(
            hintText: widget.hintText ?? "",
            hintStyle: GoogleFonts.blinker(
              color: Colors.grey.shade400,
              fontSize: widget.hintFontSize ?? w * .04,
              fontWeight: FontWeight.w400,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(w * .03),
              borderSide: BorderSide(
                color: ColorsList.locationBorderColor,
                width: 1.5,
              ),
            ),
            isCollapsed: true,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              vertical: w * .035,
              horizontal: w * .04,
            ),
            filled: true,

            fillColor: widget.backgroundColor ?? ColorsList.scaffoldColor,
            prefixIcon: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: widget.preffixhorizontalPadding ?? w * .02,
                vertical: widget.preffixverticalPadding ?? w * .02,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min, // Important to avoid full width
                children: [
                  Image.asset(
                    widget.preffixImage,
                    width: w * .06,
                    height: w * .06,
                  ),
                  if (widget.additionalImage != null)
                    SizedBox(width: w * .02), // spacing
                  if (widget.additionalImage != null)
                    SizedBox(
                      width: w * .04,
                      height: w * .04,
                      child: Image.asset(widget.additionalImage!),
                    ),
                ],
              ),
            ),

            suffixIcon: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: widget.suffixhorizontalPadding ?? w * .03,
                vertical: widget.suffixverticalPadding ?? w * .001,
              ),
              child: widget.suffixImage,
            ),
          ),
        ),
      ),
    );
  }
}
