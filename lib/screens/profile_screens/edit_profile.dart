import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:indrive/apis/auth.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/controllers/gender_controller.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/custom_textfields/custom_textfield.dart';
import 'package:indrive/utilities/differect_images/cricle_image.dart';
import 'package:indrive/utilities/with_animations/form_field.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';
import 'package:intl/intl.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  Auth authController = Get.find<Auth>();
  final genderController = Get.put(GenderController());
  TextEditingController fullNameController = TextEditingController();
  TextEditingController mobileNumberController = TextEditingController();

  TextEditingController emailController = TextEditingController();
  // TextEditingController dobController = TextEditingController();
  // TextEditingController genderController = TextEditingController();
  // Date of Birth controller and formatter
  final TextEditingController _dobController = TextEditingController();
  final DateFormat _dateFormat = DateFormat('dd/MM/yyyy');
  File? _pickedImage;

  //? label color
  Color? labelTextColors = ColorsList.labelTextNewColor;

  @override
  void initState() {
    super.initState();
    // Optional: Set a default date
    // _dobController.text = _dateFormat.format(DateTime.now());
    fullNameController.text = authController.userName.value ?? "";
    emailController.text = authController.userEmail.value ?? "";
    mobileNumberController.text = authController.phoneNumber.value;
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    mobileNumberController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });

      authController.profileImagePath.value = pickedFile.path;
    }
  }

  // Date picker function
  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(
        Duration(days: 18 * 365),
      ), // Default 18 years ago
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: ColorsList.mainAppColor ?? Colors.blue,
              onPrimary: Colors.white,
              onSurface: ColorsList.titleTextColor ?? Colors.black87,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: ColorsList.mainAppColor ?? Colors.blue,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dobController.text = _dateFormat.format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    mobileNumberController.text = authController.phoneNumber.value;

    return Scaffold(
      backgroundColor: ColorsList.scaffoldColor,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: ColorsList.scaffoldColor,
        automaticallyImplyLeading: false,
        titleSpacing: w * .03,
        scrolledUnderElevation: 0,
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
            AppFonts.textPoppins(
              context,
              "Edit",
              w * .05,
              FontWeight.w500,
              ColorsList.titleTextColor,
              TextAlign.start,
              TextOverflow.visible,
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: w * .01),
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: w * .15,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage: _pickedImage != null
                          ? FileImage(_pickedImage!)
                          : const AssetImage("assets/images/profilePicture.png")
                                as ImageProvider,
                    ),
                    // Edit Icon ko side me rakhne ke liye Positioned
                    Positioned(
                      bottom: w * .002,
                      right: w * .09,
                      child: GestureDetector(
                        onTap: _pickImage,
                        child: CustomImages.images(
                          "assets/icons/profileEditButton.png",
                          w * .05,
                          w * .05,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .035,
                  vertical: w * .04,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: w * .01),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .015),
                      child: CustomText(
                        text: "Full Name",
                        textColor: labelTextColors,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                    ),
                    // CustomTextfield(
                    //   hintText: "Enter your name here",
                    //   keyboardType: TextInputType.name,
                    // ),
                    AppFormFields.custTextFormOther(
                      context: context,
                      hintText: "Enter your name here",
                      controller: fullNameController,
                    ),

                    SizedBox(height: w * .01),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .015),
                      child: CustomText(
                        text: "Mobile number",
                        textColor: labelTextColors,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                    ),
                    AppFormFields.custTextFormOther(
                      context: context,
                      hintText: "8344661034",
                      controller: mobileNumberController,
                      // maxLength: 10,
                      readOnly: true,
                      // keyboardType: TextInputType.numberWithOptions(),
                    ),

                    SizedBox(height: w * .01),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .015),
                      child: CustomText(
                        text: "Email",
                        textColor: labelTextColors,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                    ),
                    AppFormFields.custTextFormOther(
                      context: context,
                      hintText: "xyz_email.com",
                      controller: emailController,

                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: w * .01),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .015),
                      child: CustomText(
                        text: "Date of birth",
                        textColor: labelTextColors,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                    ),

                    // Date of Birth with Calendar Picker
                    GestureDetector(
                      onTap: _selectDate,
                      child: AbsorbPointer(
                        // Prevents keyboard from showing
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: w * .03,
                            vertical: w * .035,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: ColorsList.textfieldBorderColor,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppFonts.textPoppins(
                                context,
                                _dobController.text.isEmpty
                                    ? "DD/MM/YYYY"
                                    : _dobController.text,
                                w * .036,
                                FontWeight.w600,
                                _dobController.text.isEmpty
                                    ? Colors.grey.shade500
                                    : AppColors.black,
                                TextAlign.start,
                                TextOverflow.visible,
                              ),
                              Icon(
                                Icons.calendar_today,
                                color: ColorsList.iconColor,
                                size: w * .05,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: w * .01),

                    // Gender Section - Complete Dropdown Implementation
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: w * .015),
                      child: CustomText(
                        text: "Gender",
                        textColor: labelTextColors,
                        textFontSize: w * .04,
                        textFontWeight: FontWeight.w400,
                      ),
                    ),

                    // Gender Dropdown Container
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: w * .03),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ColorsList.textfieldBorderColor,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButtonFormField<String>(
                          // GetX controller se value
                          value: genderController.selectedGender.value.isEmpty
                              ? null
                              : genderController.selectedGender.value,

                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            hintText: "Select Gender",
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: w * .038,
                            ),
                          ),

                          isExpanded: true,
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: ColorsList.iconColor,
                            size: w * .05,
                          ),
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: w * .038,
                            fontWeight: FontWeight.w600,
                          ),

                          // Dropdown items
                          items: [
                            DropdownMenuItem<String>(
                              value: "Male",
                              child: CustomText(
                                text: "Male",
                                textColor: Colors.black87,
                                textFontSize: w * .038,
                              ),
                            ),
                            DropdownMenuItem<String>(
                              value: "Female",
                              child: CustomText(
                                text: "Female",
                                textColor: Colors.black87,
                                textFontSize: w * .038,
                              ),
                            ),
                            DropdownMenuItem<String>(
                              value: "Other",
                              child: CustomText(
                                text: "Other",
                                textColor: Colors.black87,
                                textFontSize: w * .038,
                              ),
                            ),
                          ],

                          // OnChanged callback - GetX controller update karega
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              genderController.updateGender(newValue);
                            }
                          },

                          // Dropdown styling
                          dropdownColor: Colors.white,
                          menuMaxHeight: w * .3,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),

                    SizedBox(height: w * .1),

                    Obx(
                      () =>
                          AppButtons.solid(
                                context: context,
                                width: w,
                                isLoading: authController.loading.value,
                                text: "Profile Update",
                                onClicked: () async {
                                  authController.loading.value = true;
                                  await authController.updateUserProfile(
                                    name: fullNameController.text.toString(),
                                    email: emailController.text.toString(),
                                    image: _pickedImage,
                                  );
                                  await authController.getUserById();
                                  authController.loading.value = false;
                                  CustomNavigator.pop(
                                    context,
                                  ); // optional: stop loading after navigation
                                },
                              )
                              .animate()
                              .fade(duration: 1000.ms, curve: Curves.easeInOut)
                              .scale(
                                begin: const Offset(0.95, 0.95),
                                end: const Offset(1, 1),
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
