import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:indrive/apis/session_manager.dart';
import 'package:indrive/colors/colors_list.dart';
import 'package:indrive/screens/author_screens/get_started_screen.dart';
import 'package:indrive/splash/splash_screen.dart';
import 'package:indrive/utilities/buttons.dart';
import 'package:indrive/utilities/custom_images.dart';
import 'package:indrive/utilities/custom_navigation/custom_navigation.dart';
import 'package:indrive/utilities/custom_text.dart';
import 'package:indrive/utilities/with_animations/app_buttons.dart';
import 'package:indrive/utilities/with_animations/colors.dart';
import 'package:indrive/utilities/with_animations/custom_font.dart';
import 'package:indrive/utilities/with_animations/navigator.dart';

import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class PopupScreen {
  static DateTime _focusedDay = DateTime.now();
  static DateTime? _selectedDay;
  static TimeOfDay? _selectedTime;

  // static void calendarForSecheduleRide(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (BuildContext context) {
  //       return Dialog(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(16),
  //         ),
  //         child: StatefulBuilder(
  //           builder: (context, setState) {
  //             return Stack(
  //               children: [
  //                 Padding(
  //                   padding: const EdgeInsets.all(16.0),
  //                   child: Column(
  //                     mainAxisSize: MainAxisSize.min,
  //                     children: [
  //                       const SizedBox(height: 40),

  //                       // Calendar
  //                       TableCalendar(
  //                         firstDay: DateTime.utc(2020, 1, 1),
  //                         lastDay: DateTime.utc(2030, 12, 31),
  //                         focusedDay: _focusedDay,
  //                         selectedDayPredicate: (day) {
  //                           return isSameDay(_selectedDay, day);
  //                         },
  //                         onDaySelected: (selectedDay, focusedDay) {
  //                           setState(() {
  //                             _selectedDay = selectedDay;
  //                             _focusedDay = focusedDay;
  //                           });
  //                         },
  //                       ),

  //                       const SizedBox(height: 20),

  //                       // Time Picker
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         children: [
  //                           Text(
  //                             _selectedTime == null
  //                                 ? "No time selected"
  //                                 : "Time: ${_selectedTime!.format(context)}",
  //                           ),
  //                           const SizedBox(width: 10),
  //                           ElevatedButton(
  //                             onPressed: () async {
  //                               final pickedTime = await showTimePicker(
  //                                 context: context,
  //                                 initialTime: TimeOfDay.now(),
  //                               );
  //                               if (pickedTime != null) {
  //                                 setState(() {
  //                                   _selectedTime = pickedTime;
  //                                 });
  //                               }
  //                             },
  //                             child: const Text("Pick Time"),
  //                           ),
  //                         ],
  //                       ),

  //                       const SizedBox(height: 20),

  //                       // Bottom buttons
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.end,
  //                         children: [
  //                           TextButton(
  //                             onPressed: () {
  //                               Navigator.pop(context);
  //                             },
  //                             child: const Text("Cancel"),
  //                           ),
  //                           ElevatedButton(
  //                             onPressed: () {
  //                               if (_selectedDay != null &&
  //                                   _selectedTime != null) {
  //                                 Navigator.pop(context);
  //                               } else {
  //                                 ScaffoldMessenger.of(context).showSnackBar(
  //                                   const SnackBar(
  //                                     content: Text(
  //                                       "Please select both date and time",
  //                                     ),
  //                                   ),
  //                                 );
  //                               }
  //                             },
  //                             child: const Text("Book Cab"),
  //                           ),
  //                         ],
  //                       ),
  //                     ],
  //                   ),
  //                 ),

  //                 Positioned(
  //                   right: 0,
  //                   top: 0,
  //                   child: IconButton(
  //                     icon: const Icon(Icons.close),
  //                     onPressed: () {
  //                       Navigator.pop(context);
  //                     },
  //                   ),
  //                 ),
  //               ],
  //             );
  //           },
  //         ),
  //       );
  //     },
  //   );
  // }
  //?----------------
  //? add money successfully popup
  void addMoneySuccessfully(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: ColorsList.scaffoldColor,
          insetPadding: EdgeInsets.symmetric(horizontal: w * .03),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: w * .1),
              CustomImages.images("assets/images/addMoney.png", w * .7, w * .7),
              CustomText(
                text: "Add Successfully",
                textColor: ColorsList.titleTextColor,
                textFontSize: w * .06,
                textFontWeight: FontWeight.w500,
              ),
              CustomText(
                text: "Your money has been add successfully",
                textColor: ColorsList.subtitleTextColor,
                textFontSize: w * .04,
                textFontWeight: FontWeight.w400,
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: w * .06),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: "Amount",
                      textColor: ColorsList.subtitleTextColor,
                      textFontSize: w * .038,
                      textFontWeight: FontWeight.w400,
                    ),
                    SizedBox(width: w * .02),

                    CustomText(
                      text: "₹50",
                      textColor: ColorsList.titleTextColor,
                      textFontSize: w * .05,
                      textFontWeight: FontWeight.bold,
                    ),
                  ],
                ),
              ),
              SizedBox(height: w * .1),
            ],
          ),
        );
      },
    );
  }

  //? logout------------------------------------
  void logout(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: AppColors.white,
          insetPadding: EdgeInsets.symmetric(horizontal: w * .05),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(w * .04),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: w * .08),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .2,
                  vertical: w * .05,
                ),
                child: CustomImages.images(
                  "assets/images/logoutImage.png",
                  w * .35,
                  w * .35,
                ),
              ),
              AppFonts.textPoppins(
                context,
                "Logout",
                w * .06,
                FontWeight.w500,
                AppColors.black,
                TextAlign.center,
                TextOverflow.visible,
              ),
              AppFonts.textPoppins(
                context,
                "Are you sure you want to logout?",
                w * .04,
                FontWeight.w400,
                AppColors.mediumGray,
                TextAlign.center,
                TextOverflow.ellipsis,
              ),

              SizedBox(height: w * .05),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .05,
                  //  vertical: w * .05,
                ),
                child:
                    AppButtons.solid(
                          context: context,
                          width: w,
                          //  isLoading: authController.loading.value,
                          text: "Logout",
                          onClicked: () async {
                            await SessionManager.clearSession();
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SplashScreen(),
                              ),
                              (route) => false,
                            );
                          },
                        )
                        .animate()
                        .fade(duration: 1000.ms, curve: Curves.easeInOut)
                        .scale(
                          begin: const Offset(0.95, 0.95),
                          end: const Offset(1, 1),
                        ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w * .05,
                  // vertical: w * .02,
                ),
                child:
                    AppButtons.solid(
                          context: context,
                          width: w,
                          //  isLoading: authController.loading.value,
                          text: "Cancel",
                          onClicked: () {
                            CustomNavigator.pop(context);
                          },
                          backgroundColor: AppColors.white,
                          textColor: AppColors.black,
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
        );
      },
    );
  }

  //? calander----------

  //?----------------------------

  static void calendarForSecheduleRide(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return CalendarPopupDialog();
      },
    );
  }
}

// Single popup widget - no extra classes
class CalendarPopupDialog extends StatefulWidget {
  @override
  _CalendarPopupDialogState createState() => _CalendarPopupDialogState();
}

class _CalendarPopupDialogState extends State<CalendarPopupDialog>
    with TickerProviderStateMixin {
  DateTime selectedDate = DateTime(2025, 8, 16);
  TimeOfDay selectedTime = const TimeOfDay(hour: 9, minute: 32);
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Center(
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: screenWidth * 0.9,
                  height: screenHeight * 0.75,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(screenWidth * 0.04),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Header with close button
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          screenWidth * 0.05,
                          screenWidth * 0.05,
                          screenWidth * 0.05,
                          screenWidth * 0.02,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'August 2025',
                              style: TextStyle(
                                fontSize: screenWidth * 0.05,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF333333),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                padding: EdgeInsets.all(screenWidth * 0.02),
                                decoration: BoxDecoration(
                                  color: ColorsList.mainAppColor,
                                  borderRadius: BorderRadius.circular(
                                    screenWidth * 0.02,
                                  ),
                                ),
                                child: Icon(
                                  Icons.close,
                                  color: Color(0xFF666666),
                                  size: screenWidth * 0.05,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Date Section
                      Expanded(
                        flex: 2,
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.05,
                          ),
                          padding: EdgeInsets.all(screenWidth * 0.03),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border(
                              bottom: BorderSide(color: Color(0xFFE5E5E5)),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Date Label
                              Padding(
                                padding: EdgeInsets.only(
                                  bottom: screenWidth * 0.02,
                                ),
                                child: Text(
                                  'Date',
                                  style: TextStyle(
                                    fontSize: screenWidth * 0.035,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                              ),

                              // Calendar Navigation
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: _previousMonth,
                                    child: Container(
                                      padding: EdgeInsets.all(
                                        screenWidth * 0.02,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorsList.mainAppColor,
                                        borderRadius: BorderRadius.circular(
                                          screenWidth * 0.02,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.chevron_left,
                                        color: ColorsList.mainAppColor,
                                        size: screenWidth * 0.05,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        DateFormat(
                                          'MMMM yyyy',
                                        ).format(selectedDate),
                                        style: TextStyle(
                                          fontSize: screenWidth * 0.045,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF333333),
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: _nextMonth,
                                    child: Container(
                                      padding: EdgeInsets.all(
                                        screenWidth * 0.02,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorsList.mainAppColor,
                                        borderRadius: BorderRadius.circular(
                                          screenWidth * 0.02,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.chevron_right,
                                        color: ColorsList.mainAppColor,
                                        size: screenWidth * 0.05,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: screenWidth * 0.03),

                              // Weekday Headers
                              Row(
                                children: [
                                  Expanded(child: _buildDayHeader('S')),
                                  Expanded(child: _buildDayHeader('M')),
                                  Expanded(child: _buildDayHeader('T')),
                                  Expanded(child: _buildDayHeader('W')),
                                  Expanded(child: _buildDayHeader('T')),
                                  Expanded(child: _buildDayHeader('F')),
                                  Expanded(child: _buildDayHeader('S')),
                                ],
                              ),

                              SizedBox(height: screenWidth * 0.02),

                              // Calendar Grid
                              Expanded(
                                child: GridView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 7,
                                        childAspectRatio: 1,
                                        crossAxisSpacing: screenWidth * 0.008,
                                        mainAxisSpacing: screenWidth * 0.008,
                                      ),
                                  itemCount: _getDaysInMonth().length,
                                  itemBuilder: (context, index) {
                                    final dayInfo = _getDaysInMonth()[index];
                                    final isSelected =
                                        dayInfo['date'] == selectedDate;
                                    final isToday = dayInfo['isToday'] as bool;
                                    final isOtherMonth =
                                        dayInfo['month'] != selectedDate.month;

                                    return GestureDetector(
                                      onTap: isOtherMonth
                                          ? null
                                          : () => _selectDate(dayInfo['date']),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? ColorsList.mainAppColor
                                              : (isToday
                                                    ? Color(0xFFE3F2FD)
                                                    : Colors.transparent),
                                          borderRadius: BorderRadius.circular(
                                            screenWidth * 0.015,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            dayInfo['day'].toString(),
                                            style: TextStyle(
                                              fontSize: screenWidth * 0.035,
                                              color: isSelected
                                                  ? Colors.white
                                                  : (isToday
                                                        ? ColorsList
                                                              .mainAppColor
                                                        : (isOtherMonth
                                                              ? Color(
                                                                  0xFFDDDDDD,
                                                                )
                                                              : Color(
                                                                  0xFF333333,
                                                                ))),
                                              fontWeight: isSelected || isToday
                                                  ? FontWeight.w500
                                                  : FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Time Section
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                        ),
                        padding: EdgeInsets.all(screenWidth * 0.03),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            bottom: BorderSide(color: Color(0xFFE5E5E5)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Time Label
                            Padding(
                              padding: EdgeInsets.only(
                                bottom: screenWidth * 0.02,
                              ),
                              child: Text(
                                'Time',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.035,
                                  color: Color(0xFF666666),
                                ),
                              ),
                            ),

                            // Time Picker Field
                            GestureDetector(
                              onTap: () => _showTimePicker(context),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: screenWidth * 0.03,
                                  horizontal: screenWidth * 0.04,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xFFE5E5E5)),
                                  borderRadius: BorderRadius.circular(
                                    screenWidth * 0.02,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _formatTime(selectedTime),
                                      style: TextStyle(
                                        fontSize: screenWidth * 0.04,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF333333),
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_drop_down,
                                      color: Color(0xFF666666),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: screenWidth * 0.04),

                      // Cab Selection
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(screenWidth * 0.015),
                                  decoration: BoxDecoration(
                                    color: ColorsList.mainAppColor,
                                    borderRadius: BorderRadius.circular(
                                      screenWidth * 0.015,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.local_taxi,
                                    color: ColorsList.mainAppColor,
                                    size: screenWidth * 0.045,
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.03),
                                Text(
                                  'Premium Cab',
                                  style: TextStyle(
                                    fontSize: screenWidth * 0.04,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF333333),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '₹101',
                              style: TextStyle(
                                fontSize: screenWidth * 0.045,
                                fontWeight: FontWeight.w600,
                                color: ColorsList.mainAppColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: screenWidth * 0.04),

                      // Submit Button
                      Padding(
                        padding: EdgeInsets.all(screenWidth * 0.05),
                        child: GestureDetector(
                          onTap: () => _confirmBooking(context),
                          child: Container(
                            width: double.infinity,
                            height: screenWidth * 0.12,
                            decoration: BoxDecoration(
                              color: ColorsList.mainAppColor,
                              borderRadius: BorderRadius.circular(
                                screenWidth * 0.02,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'Submit',
                                style: TextStyle(
                                  fontSize: screenWidth * 0.045,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: screenWidth * 0.02),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDayHeader(String day) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Center(
        child: Text(
          day,
          style: TextStyle(
            fontSize: MediaQuery.of(context).size.width * 0.03,
            color: Color(0xFF999999),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getDaysInMonth() {
    final firstDay = DateTime(selectedDate.year, selectedDate.month, 1);
    final lastDay = DateTime(selectedDate.year, selectedDate.month + 1, 0);
    final firstDayOfWeek = firstDay.subtract(
      Duration(days: firstDay.weekday % 7),
    );

    List<Map<String, dynamic>> days = [];
    DateTime current = firstDayOfWeek;

    while (current.isBefore(lastDay.add(Duration(days: 7)))) {
      days.add({
        'day': current.day,
        'month': current.month,
        'year': current.year,
        'date': current,
        'isToday': _isToday(current),
      });
      current = current.add(Duration(days: 1));
    }

    return days.take(42).toList();
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  void _selectDate(DateTime date) {
    setState(() {
      selectedDate = date;
    });
  }

  void _previousMonth() {
    setState(() {
      selectedDate = DateTime(selectedDate.year, selectedDate.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      selectedDate = DateTime(selectedDate.year, selectedDate.month + 1, 1);
    });
  }

  Future<void> _showTimePicker(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: ColorsList.mainAppColor,
              onPrimary: Colors.white,
              onSurface: Color(0xFF333333),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void _confirmBooking(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Booking confirmed for ${DateFormat('MMM dd').format(selectedDate)} at ${_formatTime(selectedTime)}',
        ),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('hh:mm a').format(dt);
  }
}
