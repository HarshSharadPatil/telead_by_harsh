import 'package:flutter/material.dart';

class StaticSize {
  static const double _figmaDesignHeight = 812.0; // your figma screen height
  static const double _figmaDesignWidth = 375.0;  // your figma screen width

  static double h(double figmaHeight, BuildContext context) {
    return MediaQuery.of(context).size.height * (figmaHeight / _figmaDesignHeight);
  }

  static double w(double figmaWidth, BuildContext context) {
    return MediaQuery.of(context).size.width * (figmaWidth / _figmaDesignWidth);
  }
    static double wp(double figmaWidth, BuildContext context) {
    return MediaQuery.of(context).size.width * figmaWidth;;
  }
  
  static double hp(double figmaHeight, BuildContext context) {
    return MediaQuery.of(context).size.height * figmaHeight;
  }
}
