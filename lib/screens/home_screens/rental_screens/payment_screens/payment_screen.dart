import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  Controllers checkBoxController = Get.find<Controllers>();
  final List uplAppIconList = [
    "assets/icons/phonepayIcon.png",
    "assets/icons/googlepayIcon.png",
    "assets/icons/paytmIcon.png",
    "assets/icons/amazonpayIcon.png",
  ];
  final List paymentAppNameList = [
    "PhonePe UPI",
    "Google Pay",
    "Paytm UPI",
    "Amazon Pay UPI",
  ];
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        titleSpacing: w * .035,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                //? back arrow
                CustomNavigation.pop(context);
              },
              child: Icon(
                Icons.arrow_back,
                size: w * .07,
                color: ColorsList.iconColor,
              ),
            ),
            SizedBox(width: w * .035),
            CustomText(
              text: "Payment",
              textColor: ColorsList.titleTextColor,
              textFontSize: w * .05,
              textFontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * .04, vertical: w * .04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Wallets",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .04,
                textFontWeight: FontWeight.w400,
              ),
              SizedBox(height: w * .02),
              //wallet container
              Container(
                width: double.infinity,
                // height: w * .28,
                color: ColorsList.scaffoldColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .04,
                    vertical: w * .04,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          // horizontal: w * .04,
                          vertical: w * .005,
                        ),
                        child: CustomImages.images(
                          "assets/icons/walletIcon.png",
                          w * .055,
                          w * .055,
                        ),
                      ),
                      SizedBox(width: w * .02),
                      SizedBox(
                        width: w * .35,
                        // color: Colors.amber,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Indrive Wallet",
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .048,
                              textFontWeight: FontWeight.w400,
                            ),
                            CustomText(
                              text: "Low Balance: ₹100.0",
                              textColor: ColorsList.greenBorderColor,
                              textFontSize: w * .033,
                              textFontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: w * .01),
                            Padding(
                              padding: EdgeInsets.only(right: w * .02),
                              child: Buttons(
                                buttonHeight: w * .1,
                                borderRadius: 20,
                                onTap: () {},
                                buttonText: CustomText(
                                  text: "Pay with Wallet",
                                  textColor: ColorsList.mainButtonTextColor,
                                  textFontSize: w * .03,
                                  textFontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      Obx(
                        () => GestureDetector(
                          onTap: () {
                            checkBoxController.selectedPaymentIndex.value =
                                0; // wallet index
                          },
                          child: Container(
                            width: w * .06,
                            height: w * .06,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: ColorsList.textfieldBorderColorSe,
                              ),
                              color: Colors.white,
                            ),
                            child:
                                checkBoxController.selectedPaymentIndex.value ==
                                    0
                                ? Padding(
                                    padding: EdgeInsets.all(w * .01),
                                    child: CircleAvatar(
                                      radius: w * .02,
                                      backgroundColor: ColorsList.mainAppColor,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: w * .02),
              CustomText(
                text: "Recommended",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .04,
                textFontWeight: FontWeight.w400,
              ),
              SizedBox(height: w * .02),
              Container(
                width: double.infinity,
                color: ColorsList.scaffoldColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .04,
                    vertical: w * .04,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: w * .08,
                        height: w * .08,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),

                          color: ColorsList.addBackgroundColor,
                        ),
                        child: Icon(
                          Icons.add,
                          color: ColorsList.mainButtonColor,
                        ),
                      ),
                      SizedBox(width: w * .03),
                      CustomText(
                        text: "Add promo code",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .042,
                        textFontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: w * .02),
              CustomText(
                text: "Pay By Any UPI App",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .04,
                textFontWeight: FontWeight.w400,
              ),
              SizedBox(height: w * .02),
              // Container(
              //   width: double.infinity,
              //   // height: w * .28,
              //   color: ColorsList.scaffoldColor,
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(
              //       horizontal: w * .04,
              //       vertical: w * .04,
              //     ),
              //     child: Column(
              //       children: List.generate(4, (index) {
              //         return Column(
              //           children: [
              //             Row(
              //               mainAxisAlignment: MainAxisAlignment.start,
              //               crossAxisAlignment: CrossAxisAlignment.start,
              //               children: [
              //                 Padding(
              //                   padding: EdgeInsets.symmetric(
              //                     vertical: w * .005,
              //                   ),
              //                   child: CustomImages.images(
              //                     uplAppIconList[index],
              //                     w * .065,
              //                     w * .065,
              //                   ),
              //                 ),
              //                 SizedBox(width: w * .02),
              //                 CustomText(
              //                   text: paymentAppNameList[index],
              //                   textColor: ColorsList.titleTextColor,
              //                   textFontSize: w * .045,
              //                   textFontWeight: FontWeight.w400,
              //                 ),
              //                 Spacer(),
              //                 Obx(
              //                   () => GestureDetector(
              //                     onTap: () {
              //                       checkBoxController.phonePayCheck.value =
              //                           !checkBoxController.phonePayCheck.value;
              //                     },
              //                     child: checkBoxController.phonePayCheck.value
              //                         ? Container(
              //                             width: w * .06,
              //                             height: w * .06,
              //                             decoration: BoxDecoration(
              //                               borderRadius: BorderRadius.circular(
              //                                 20,
              //                               ),
              //                               border: Border.all(
              //                                 color: ColorsList
              //                                     .textfieldBorderColorSe,
              //                               ),
              //                               color: Colors.white,
              //                             ),
              //                           )
              //                         : Container(
              //                             width: w * .06,
              //                             height: w * .06,
              //                             decoration: BoxDecoration(
              //                               borderRadius: BorderRadius.circular(
              //                                 20,
              //                               ),
              //                               color: ColorsList
              //                                   .textfieldBorderColorSe,
              //                             ),
              //                             child: Padding(
              //                               padding: EdgeInsets.all(w * .01),
              //                               child: CircleAvatar(
              //                                 radius: w * .02,
              //                                 backgroundColor:
              //                                     ColorsList.mainAppColor,
              //                               ),
              //                             ),
              //                           ),
              //                   ),
              //                 ),
              //               ],
              //             ),
              //             SizedBox(height: w * .02),
              //             if (index != 3) Divider(),
              //             SizedBox(height: w * .02),
              //           ],
              //         );
              //       }),
              //     ),
              //   ),
              // ),
              //?--------------------
              Container(
                width: double.infinity,
                color: ColorsList.scaffoldColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .04,
                    vertical: w * .04,
                  ),
                  child: Column(
                    children: List.generate(paymentAppNameList.length, (index) {
                      return Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: w * .005,
                                ),
                                child: CustomImages.images(
                                  uplAppIconList[index],
                                  w * .065,
                                  w * .065,
                                ),
                              ),
                              SizedBox(width: w * .02),
                              CustomText(
                                text: paymentAppNameList[index],
                                textColor: ColorsList.titleTextColor,
                                textFontSize: w * .045,
                                textFontWeight: FontWeight.w400,
                              ),
                              Spacer(),
                              Obx(
                                () => GestureDetector(
                                  onTap: () {
                                    checkBoxController
                                            .selectedPaymentIndex
                                            .value =
                                        index + 1;
                                    // index 0 = PhonePe => 1
                                    // index 1 = Google Pay => 2
                                    // index 2 = Paytm => 3
                                    // index 3 = Amazon Pay => 4
                                  },
                                  child: Container(
                                    width: w * .06,
                                    height: w * .06,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color:
                                            ColorsList.textfieldBorderColorSe,
                                      ),
                                      color: Colors.white,
                                    ),
                                    child:
                                        checkBoxController
                                                .selectedPaymentIndex
                                                .value ==
                                            index + 1
                                        ? Padding(
                                            padding: EdgeInsets.all(w * .01),
                                            child: CircleAvatar(
                                              radius: w * .02,
                                              backgroundColor:
                                                  ColorsList.mainAppColor,
                                            ),
                                          )
                                        : null,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: w * .02),
                          if (index != paymentAppNameList.length - 1) Divider(),
                          SizedBox(height: w * .02),
                        ],
                      );
                    }),
                  ),
                ),
              ),
              SizedBox(height: w * .02),
              CustomText(
                text: "More Payment Options",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .04,
                textFontWeight: FontWeight.w400,
              ),
              SizedBox(height: w * .02),
              Container(
                width: double.infinity,
                // height: w * .28,
                color: ColorsList.scaffoldColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * .04,
                    vertical: w * .04,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: w * .005),
                        child: CustomImages.images(
                          "assets/icons/moneyIcon.png",
                          w * .065,
                          w * .065,
                        ),
                      ),
                      SizedBox(width: w * .03),
                      CustomText(
                        text: "Cash",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .045,
                        textFontWeight: FontWeight.w400,
                      ),
                      Spacer(),
                      Obx(
                        () => GestureDetector(
                          onTap: () {
                            checkBoxController.selectedPaymentIndex.value =
                                5; // cash index
                          },
                          child: Container(
                            width: w * .06,
                            height: w * .06,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: ColorsList.textfieldBorderColorSe,
                              ),
                              color: Colors.white,
                            ),
                            child:
                                checkBoxController.selectedPaymentIndex.value ==
                                    5
                                ? Padding(
                                    padding: EdgeInsets.all(w * .01),
                                    child: CircleAvatar(
                                      radius: w * .02,
                                      backgroundColor: ColorsList.mainAppColor,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: w * .1),
              // Buttons(
              //   //? navigate
              //   onTap: () {},
              //   buttonText: CustomText(
              //     text: "Confirm",
              //     textColor: ColorsList.mainButtonTextColor,
              //     textFontSize: w * .05,
              //     textFontWeight: FontWeight.w500,
              //   ),
              // ),
              AppButtons.solid(
                    context: context,
                    width: w,
                    isFullWidth: true,
                    text: "Confirm",

                    onClicked: () {},
                  )
                  .animate()
                  .fade(duration: 1000.ms, curve: Curves.easeInOut)
                  .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1, 1),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
