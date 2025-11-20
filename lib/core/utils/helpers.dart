import 'package:flutter/material.dart';

class Helpers {
  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }
  
  static double getResponsiveFontSize(BuildContext context, double baseSize) {
    double scaleFactor = MediaQuery.of(context).textScaleFactor;
    double width = MediaQuery.of(context).size.width;
    
    if (width < 360) return baseSize * 0.9;
    if (width > 600) return baseSize * 1.2;
    return baseSize;
  }
}