//device.dart

import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
//import 'package:flutter_sizer/flutter_sizer.dart';

class DevType {
  static late ScreenType screenType;

  static void initialize() {
    /*double width = MediaQuery.of(context).size.width;
    if (width < 600) {
      screenType = ScreenType.mobile;
    } else if (width >= 600 && width < 1200) {
      screenType = ScreenType.tablet;
    } else {
      screenType = ScreenType.desktop;
    } */
    screenType = ScreenType.tablet;
  }
}
