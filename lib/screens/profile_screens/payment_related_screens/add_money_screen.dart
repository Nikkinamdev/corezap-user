//?-------------------------------
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:indrive/apis/wallet.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/popup_screens/popup_screen.dart';
import 'package:indrive/utilities/with_animations/addmoney.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/colors.dart';

import '../../../payment_gateway/rezorpay.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  final TextEditingController _amountController = TextEditingController();
  final FocusNode _amountFocusNode = FocusNode();
  WalletApiController addWallet = Get.put(WalletApiController());
  final razorpayController = Get.put(RazorpayController());

  @override
  void initState() {
    super.initState();
    _amountFocusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    _amountFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        titleSpacing: w * .03,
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
            SizedBox(width: w * .02),
            CustomText(
              text: "Add Money",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .05,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * .065,
                vertical: w * .04,
              ),
              child: CustomImages.images(
                "assets/images/addMoneyImage.png",
                w * 1.0,
                w * 1.0,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * .06),
              child: CustomText(
                text:
                    "Indrive wallet can only be used to pay for bike rides on Indrive",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .042,
                textFontWeight: FontWeight.w400,
                textalign: TextAlign.center,
              ),
            ),

            //? enter amount for add money in wallet-=----
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * .03),
              child: BalanceTextField(
                border: true,
                textColor: AppColors.black,
                controller: _amountController,
              ),
            ),
            SizedBox(height: w * .3),
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: w * .04),
            //   child:
            //    Buttons(
            //     //? navigate
            //     onTap: () {
            //       if (_amountController.text.isNotEmpty) {
            //         //? add money successfully popup
            //         PopupScreen().addMoneySuccessfully(context);
            //       }
            //     },
            //     buttonText: CustomText(
            //       text: "+ Add Money",
            //       textColor: ColorsList.mainButtonTextColor,
            //       textFontSize: w * .05,
            //       textFontWeight: FontWeight.w500,
            //     ),
            //   ),
            // ),
            //new
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * .04),
              child:
                  AppButtons.solid(
                        context: context,
                        width: w,
                        // isLoading:
                        //     authController.loading.value,
                        text: "+ Add Money",
                        onClicked: () async {
                          if (_amountController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: CustomText(
                                  text: "Enter Wallet Amount",
                                ),
                              ),
                            );
                          } else if (_amountController.text.isNotEmpty) {
                            await addWallet.addWallet(_amountController.text);
                            if (addWallet.walletStatus == true) {
                              razorpayController.openCheckout(
                                amount: _amountController.text,
                                orderId: addWallet.orderId.value,
                              );
                            } else {}
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: CustomText(
                                  text: addWallet.walletMessage.toString(),
                                ),
                              ),
                            );
                          }

                          // if (_amountController.text.isNotEmpty) {
                          //
                          //   //? add money successfully popup
                          //   PopupScreen().addMoneySuccessfully(context);
                          // }
                        },
                      )
                      .animate()
                      .fade(duration: 1000.ms, curve: Curves.easeInOut)
                      .scale(
                        begin: const Offset(0.95, 0.95),
                        end: const Offset(1, 1),
                      ),
            ),
            SizedBox(height: w * .05),
          ],
        ),
      ),
    );
  }

  // Calculate dynamic position for rupee symbol based on text length
  double _calculateRupeePosition() {
    if (_amountController.text.isEmpty) return 0;

    // Estimate text width based on character count
    double charWidth = 20; // Approximate width per character
    int textLength = _amountController.text.length;
    double estimatedTextWidth = textLength * charWidth;

    // Center the rupee symbol relative to text
    double fieldWidth = 200; // Approximate field width
    double rupeePosition = (fieldWidth - estimatedTextWidth) / 2 - 10;

    return rupeePosition.clamp(0.0, fieldWidth * 0.3);
  }
}

// Custom InputFormatter for max value
class MaxValueInputFormatter extends TextInputFormatter {
  final int maxValue;

  MaxValueInputFormatter(this.maxValue);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final int? newValueInt = int.tryParse(newValue.text);
    if (newValueInt == null || newValueInt <= maxValue) {
      return newValue;
    }

    return oldValue;
  }
}
