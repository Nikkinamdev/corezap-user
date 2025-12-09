import 'package:flutter/material.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/colors.dart';

class CustomPromoCodeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String cashbackText;
  final String buttonText;
  final IconData icon;
  final VoidCallback? onTap;

  const CustomPromoCodeCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.cashbackText,
    required this.buttonText,
    this.icon = Icons.pedal_bike,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.symmetric(vertical: h * 0.01),
      padding: EdgeInsets.all(w * 0.04),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(w * 0.045),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.09),
            blurRadius: w * 0.025,
            offset: Offset(w * 0.005, h * 0.005),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: w * 0.045,
                backgroundColor: Colors.green.shade100,
                child: Icon(icon, color: Colors.green, size: w * 0.045),
              ),
              SizedBox(width: w * 0.03),

              Expanded(
                child: CustomText(
                  text: title,

                  textFontSize: w * 0.045,
                  textFontWeight: FontWeight.bold,
                ),
              ),

              GestureDetector(
                onTap: onTap,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * 0.04,
                    vertical: h * 0.01,
                  ),
                  decoration: BoxDecoration(
                    color: buttonText == "Applied"
                        ? AppColors.primaryRed
                        : Colors.green,
                    borderRadius: BorderRadius.circular(w * 0.05),
                  ),
                  child: CustomText(
                    text: buttonText,
                    textFontWeight: FontWeight.w600,
                    textColor: Colors.white,
                    textFontSize: w * 0.038,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: h * 0.012),

          CustomText(
            text: subtitle,
            textColor: Colors.grey.shade700,
            textFontSize: w * 0.035,
          ),

          SizedBox(height: h * 0.008),

          Row(
            children: List.generate(
              30,
              (index) => Expanded(
                child: Container(
                  height: 1,
                  color: index % 2 == 0
                      ? Colors.grey.shade300
                      : Colors.transparent,
                ),
              ),
            ),
          ),

          SizedBox(height: h * 0.012),

          CustomText(
            text: cashbackText,
            textFontSize: w * 0.037,
            textFontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
