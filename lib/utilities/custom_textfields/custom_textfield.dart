//import 'package:cab_booking_app/colors/colors_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../colors/colors_list.dart';
//import 'package:google_fonts/google_fonts.dart';

class CustomTextfield extends StatefulWidget {
  final String hintText;
  final TextInputType keyboardType;
  double? width;
  //final int maxCharacters;
  CustomTextfield({
    super.key,
    required this.hintText,
    required this.keyboardType,
    this.width,
  });

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  TextEditingController customController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return SizedBox(
      width: widget.width ?? double.infinity,
      height: w * .13,
      child: TextFormField(
        controller: customController,
        keyboardType: widget.keyboardType,

        // maxLength: widget.maxCharacters,
        style: GoogleFonts.poppins(
          color: ColorsList.textColor,
          fontSize: w * 0.04,
          fontWeight: FontWeight.w500,
        ),

        cursorColor: ColorsList.textColor,
        cursorWidth: 2.0,
        cursorHeight: w * 0.05,
        decoration: InputDecoration(
          isCollapsed: true,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            vertical: w * .03,
            horizontal: w * .03,
          ),
          hintText: widget.hintText,
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: w * .035,
            fontWeight: FontWeight.w400,
          ),
          // add country code
          // prefixText: "+${91} ",
          // prefixStyle: GoogleFonts.poppins(
          //   fontSize: w * .035,
          //   fontWeight: FontWeight.w600,
          //   color: ColorsList.textColor,
          // ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(w * .02),
            borderSide: BorderSide(color: ColorsList.textfieldBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(w * .02),
            borderSide: BorderSide(color: ColorsList.textfieldBorderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(w * .02),
            borderSide: BorderSide(color: ColorsList.textfieldBorderColor),
          ),
        ),
      ),
    );
  }
}

//? max value set class
class MaxValueInputFormatter extends TextInputFormatter {
  final int max;

  MaxValueInputFormatter(this.max);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) return newValue;

    // prevent very long strings
    if (newValue.text.length > 6)
      return oldValue; // 50000 is 5 digits, extra safety

    try {
      final intValue = int.parse(newValue.text);
      if (intValue > max) {
        // agar exceed kare to old value wapas do
        return oldValue;
      }
      return newValue;
    } catch (e) {
      return oldValue;
    }
  }
}
