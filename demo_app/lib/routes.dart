import 'package:demo_app/screens/assignment_screen/assignment_screen.dart';
import 'package:demo_app/screens/datesheet_screen/datesheet_screen.dart';
import 'package:demo_app/screens/faq_screen/faq_screen.dart';
import 'package:demo_app/screens/fee_screen/fee_screen.dart';
import 'package:demo_app/screens/home_screen/admin_screen.dart';
import 'package:demo_app/screens/home_screen/home_screen.dart';
import 'package:demo_app/screens/login_screen/login_screen.dart';
import 'package:demo_app/screens/login_screen/login_screen2.dart';
import 'package:demo_app/screens/login_screen/login_teacher.dart';
import 'package:demo_app/screens/profile_screen/new_profile.dart';
import 'package:demo_app/screens/profile_screen/profile_screen.dart';
import 'package:demo_app/screens/signup_screen/signup_screen.dart';
import 'package:demo_app/screens/splash_screen/splash_screen.dart';
import 'package:demo_app/screens/user_screen/user_screen.dart';
import 'package:demo_app/screens/signup_screen/signup_teacher.dart';
import 'package:demo_app/screens/assignment_screen/assignment_teacher.dart';
import 'package:demo_app/screens/timetable_screen/timetable_screen.dart';
import 'package:demo_app/screens/holiday_screen/holiday_screen.dart';
import 'package:flutter/cupertino.dart';

Map<String, WidgetBuilder> routes = {
  //all screens will be registered here like manifest in android
  SplashScreen.routeName: (context) => SplashScreen(),
  LoginScreen.routeName: (context) => LoginScreen(),
  AssignmentScreen.routeName: (context) => AssignmentScreen(),
  AssignmentTeacherScreen.routeName: (context) => AssignmentTeacherScreen(),
  FeeScreen.routeName: (context) => FeeScreen(),
  DateSheetScreen.routeName: (context) => DateSheetScreen(),
  MyProfileScreen.routeName: (context) => MyProfileScreen(),
  HomeScreen.routeName: (context) => HomeScreen(),
  NewProfileScreen.routeName: (context) => NewProfileScreen(),
  AdminScreen.routeName: (context) => AdminScreen(),
  LoginScreenTeacher.routeName: (context) => LoginScreenTeacher(),
  FaqScreen.routeName: (context) => FaqScreen(),
  UserScreen.routeName: (context) => UserScreen(),
  LoginScreen2.routeName: (context) => LoginScreen2(),
  SignupScreen.routeName: (context) => SignupScreen(),
  SignupScreenTeacher.routeName: (context) => SignupScreenTeacher(),
  TimetableScreen.routeName: (context) => TimetableScreen(),
  HolidayScreen.routeName: (context) => HolidayScreen(),
};
