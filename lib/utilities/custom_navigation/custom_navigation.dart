import 'package:flutter/material.dart';

class CustomNavigation {
  // Push a new page
  static push(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  // Push and replace current page
  static pushReplacement(BuildContext context, Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  // Pop current page
  static pop(BuildContext context) {
    Navigator.pop(context);
  }

  // Pop all previous pages and go to new page
  static pushAndRemoveUntil(BuildContext context, Widget page) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }
}
