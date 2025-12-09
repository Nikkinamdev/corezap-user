import 'package:flutter/material.dart';

class CricleImage {
  Widget circleImage(
    BuildContext context,
    String imagePath, {
    double? circleSize,
  }) {
    double w = MediaQuery.of(context).size.width;
    return CircleAvatar(
      radius: circleSize ?? w * .07,
      backgroundColor: Colors.grey.shade300,
      backgroundImage: imagePath != null && imagePath.isNotEmpty
          ? AssetImage(imagePath) //  NetworkImage(imageUrl)
          : null,
      child: (imagePath == null || imagePath.isEmpty)
          ? Icon(Icons.person, size: w * .08, color: Colors.grey.shade700)
          : null,
    );
  }
}
