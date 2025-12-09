import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_text.dart';

class SelectCab extends StatelessWidget {
  Controllers indexController = Get.find<Controllers>();
  String cabImage;
  String cabName;
  String cabTime;
  String cabCost;
  String? cabSubTile;
  String cabdropTime;
  double? imageWidth;
  double? imageHeight;
  double? horizontalWidth;
  double? verticalHeight;
  final bool isSelected;
  double? gap;
  double? rightPadding;

  SelectCab({
    super.key,
    required this.cabImage,
    required this.cabCost,
    required this.cabName,
    required this.cabTime,
    required this.cabdropTime,
    this.gap,
    this.verticalHeight,
    this.cabSubTile,
    this.imageWidth,
    this.imageHeight,
    this.isSelected = false,
    this.horizontalWidth,
    this.rightPadding,
  });

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(vertical:  w * 0.02,horizontal: w*0.02),
      margin: EdgeInsets.only(top:  w * 0.02),
      width: double.infinity,
      //color: ColorsList.locationBorderColor,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected
              ? ColorsList.locationBorderColor
              : ColorsList.textfieldBorderColorSe,
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            spreadRadius: 0.2,
            blurRadius: 0.2,
            color: isSelected
                ? ColorsList.locationBorderColor
                : Colors.transparent,
            //ColorsList.locationBorderColor,
          ),
        ],
        color: ColorsList.scaffoldColor,
      ),

      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalWidth ?? w * .025,
          vertical: verticalHeight ?? w * .016,
        ),
        child: Row(
          //  crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.network(
              cabImage,
              placeholderBuilder: (context) =>
                  const SizedBox(width: 24, height: 24, child: SizedBox()),
              height: 80,
              width: 80,
              fit: BoxFit.contain,
            ),

            SizedBox(width: gap ?? w * .02),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      cabName,
                      style: TextStyle(
                        fontSize: w * .044,
                        color: ColorsList.titleTextColor,
                        // fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (cabSubTile != null && cabSubTile!.isNotEmpty) ...[
                      SizedBox(width: w * .01),
                      Text(
                        cabSubTile!,
                        style: TextStyle(
                          fontSize: w * .044,
                          color: ColorsList.greenButtonColor,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),

                SizedBox(height: w * .005),
                CustomText(
                  text: cabTime,
                  textColor: ColorsList.subtitleTextColor,
                  textFontSize: w * .03,
                  textFontWeight: FontWeight.w400,
                ),
                // CustomText(
                //   text: "10 kilometers included",
                //   textColor: ColorsList.subtitleTextColor,
                //   textFontSize: w * .03,
                //   textFontWeight: FontWeight.w400,
                // ),
              ],
            ),
            Spacer(),
            Column(
              // crossAxisAlignment: CrossAxisAlignment.,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      cabCost,
                      style: TextStyle(
                        fontSize: w * .044,
                        color: ColorsList.titleTextColor,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    CustomText(
                      text: "",
                      textColor: ColorsList.subtitleTextColor,
                      textFontSize: w * .03,
                      textFontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: w * .01),
                  ],
                ),
                SizedBox(height: w * .005),
                CustomText(
                  text: cabdropTime,
                  textColor: ColorsList.subtitleTextColor,
                  textFontSize: w * .03,
                  textFontWeight: FontWeight.w400,
                ),
              ],
            ),
            SizedBox(width: rightPadding ?? 0),
          ],
        ),
      ),
    );
  }
}
