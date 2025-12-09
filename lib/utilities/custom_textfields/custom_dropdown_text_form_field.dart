import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:indrive/colors/colors_list.dart';

class CustomDropdownTextFormField extends StatelessWidget {
  final String hintText;
  final List<String> items;
  final String? value;
  final Function(String?) onChanged;

  const CustomDropdownTextFormField({
    super.key,
    required this.hintText,
    required this.items,
    required this.onChanged,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return DropdownButtonFormField<String>(
      initialValue: value,
      style: GoogleFonts.poppins(
        color: ColorsList.textColor,
        fontSize: w * 0.04,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.poppins(
          color: Colors.grey,
          fontSize: w * .035,
          fontWeight: FontWeight.w400,
        ),
        //? background color
        filled: true,
        fillColor: ColorsList.scaffoldColor,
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
        contentPadding: EdgeInsets.symmetric(
          horizontal: w * .03,
          vertical: w * .03,
        ),
      ),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        size: w * .07,
        color: ColorsList.titleTextColor,
      ),
      items: items.map((String item) {
        return DropdownMenuItem<String>(value: item, child: Text(item));
      }).toList(),
      onChanged: onChanged,
    );
  }
}
