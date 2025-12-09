import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:indrive/apis/wallet.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/controllers.dart';
import 'package:indrive/screens/profile_screens/add_offer_code_screen.dart';
import 'package:indrive/screens/profile_screens/payment_related_screens/add_money_screen.dart';
import 'package:indrive/screens/profile_screens/payment_related_screens/transactions_history_screen.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';

class ProfilePaymentScreen extends StatefulWidget {
  const ProfilePaymentScreen({super.key});

  @override
  State<ProfilePaymentScreen> createState() => _ProfilePaymentScreenState();
}

class _ProfilePaymentScreenState extends State<ProfilePaymentScreen> {

  final WalletButtonController walletButtonController = Get.put(
    WalletButtonController(),
  );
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
  WalletApiController getWallet = Get.put(WalletApiController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getWallet.getWallet();
  }
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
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
                textFontSize: w * .035,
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
                          w * .04,
                          w * .04,
                        ),
                      ),
                      SizedBox(width: w * .02),
                      SizedBox(
                        width: w * .75,
                        // color: Colors.amber,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Indrive Wallet",
                              textColor: ColorsList.titleTextColor,
                              textFontSize: w * .04,
                              textFontWeight: FontWeight.w400,
                            ),
                            CustomText(
                              text: "Low Balance: ${getWallet.walletBalance.value}",
                              textColor: ColorsList.greenButtonColor,
                              textFontSize: w * .028,
                              textFontWeight: FontWeight.w400,
                            ),
                            SizedBox(height: w * .02),
                            Row(
                              children: [
                                Spacer(),
                                Obx(
                                  () => Buttons(
                                    buttonWidth: w * .3,
                                    buttonHeight: w * .07,
                                    borderRadius: w * .05,
                                    buttonColor:
                                        walletButtonController
                                                .selectedIndex
                                                .value ==
                                            0
                                        ? ColorsList
                                              .mainButtonColor // Active color
                                        : ColorsList
                                              .scaffoldColor, // Default color
                                    borderColor: ColorsList.mainBlurLightColor,
                                    onTap: () async {
                                      walletButtonController.selectButton(0);
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => AddMoneyScreen(),
                                        ),
                                      );
                                      walletButtonController.resetSelection();
                                    },

                                    buttonText: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: w * .01,
                                        vertical: w * .01,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            width: w * .05,
                                            height: w * .05,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color:
                                                  ColorsList.addBackgroundColor,
                                            ),
                                            child: Icon(
                                              Icons.add,
                                              color: ColorsList.mainButtonColor,
                                              size: w * .04,
                                            ),
                                          ),
                                          SizedBox(width: w * .015),
                                          CustomText(
                                            text: "Add Money",
                                            textColor:
                                                walletButtonController
                                                        .selectedIndex
                                                        .value ==
                                                    0
                                                ? // Active color
                                                  ColorsList.scaffoldColor
                                                : ColorsList.mainButtonColor,
                                            textFontSize: w * .03,
                                            textFontWeight: FontWeight.w400,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: w * .02),
                                Obx(
                                  () => Buttons(
                                    buttonWidth: w * .3,
                                    buttonHeight: w * .07,
                                    borderRadius: w * .05,
                                    buttonColor:
                                        walletButtonController
                                                .selectedIndex
                                                .value ==
                                            1
                                        ? ColorsList
                                              .mainButtonColor // Active color
                                        : ColorsList
                                              .scaffoldColor, // Default color
                                    borderColor: ColorsList.mainBlurLightColor,
                                    onTap: () async {
                                      walletButtonController.selectButton(1);

                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              TransactionsHistoryScreen(),
                                        ),
                                      );

                                      walletButtonController.resetSelection();
                                    },
                                    buttonText: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: w * .005,
                                        vertical: w * .01,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomImages.images(
                                            "assets/icons/transactionsIcon.png",
                                            w * .04,
                                            w * .04,
                                          ),
                                          SizedBox(width: w * .015),
                                          CustomText(
                                            text: "Transactions",
                                            textColor:
                                                walletButtonController
                                                        .selectedIndex
                                                        .value ==
                                                    1
                                                ? // Active color
                                                  ColorsList.scaffoldColor
                                                : ColorsList.mainButtonColor,
                                            textFontSize: w * .03,
                                            textFontWeight: FontWeight.w400,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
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
                textFontSize: w * .035,
                textFontWeight: FontWeight.w400,
              ),
              SizedBox(height: w * .02),
              GestureDetector(
                onTap: () {
                  CustomNavigation.push(context, AddOfferCodeScreen());
                },
                child: Container(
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
                          width: w * .06,
                          height: w * .06,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),

                            color: ColorsList.addBackgroundColor,
                          ),
                          child: Icon(
                            Icons.add,
                            color: ColorsList.mainButtonColor,
                            size: w * .05,
                          ),
                        ),
                        SizedBox(width: w * .02),
                        CustomText(
                          text: "Add promo code",
                          textColor: ColorsList.titleTextColor,
                          textFontSize: w * .038,
                          textFontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: w * .02),
              CustomText(
                text: "Pay By Any UPI App",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .035,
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
                  child: Column(
                    children: List.generate(4, (index) {
                      return Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: w * .005,
                                ),
                                child: CustomImages.images(
                                  uplAppIconList[index],
                                  w * .06,
                                  w * .06,
                                ),
                              ),
                              SizedBox(width: w * .02),
                              CustomText(
                                text: paymentAppNameList[index],
                                textColor: ColorsList.titleTextColor,
                                textFontSize: w * .04,
                                textFontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          SizedBox(height: w * .015),
                          if (index != 3) Divider(),
                          SizedBox(height: w * .015),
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
                textFontSize: w * .035,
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: w * .005),
                        child: CustomImages.images(
                          "assets/icons/moneyIcon.png",
                          w * .06,
                          w * .06,
                        ),
                      ),
                      SizedBox(width: w * .02),
                      CustomText(
                        text: "Cash",
                        textColor: ColorsList.titleTextColor,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: w * .1),
            ],
          ),
        ),
      ),
    );
  }
}
