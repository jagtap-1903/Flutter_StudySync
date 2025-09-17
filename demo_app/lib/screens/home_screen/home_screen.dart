import 'package:demo_app/constants.dart';
//import 'package:demo_app/device.dart';

import 'package:demo_app/screens/assignment_screen/assignment_screen.dart';
import 'package:demo_app/screens/datesheet_screen/datesheet_screen.dart';
import 'package:demo_app/screens/faq_screen/faq_screen.dart';
import 'package:demo_app/screens/fee_screen/fee_screen.dart';
import 'package:demo_app/screens/holiday_screen/holiday_screen.dart';
import 'package:demo_app/screens/login_screen/login_screen.dart';
import 'package:demo_app/screens/login_screen/login_screen2.dart';
import 'package:demo_app/screens/profile_screen/new_profile.dart';
import 'package:demo_app/screens/profile_screen/profile_screen.dart';
import 'package:demo_app/screens/timetable_screen/timetable_screen.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
//import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:demo_app/screens/home_screen/widgets/student_data.dart';
//import 'package:responsive_sizer/responsive_sizer.dart';

//originally it was class HomeScreen extends StatelessWidget
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  static String routeName = 'HomeScreen';

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _userName; //initialize _userName as nullable
  //late String _userName;

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  //funition to load the UserName
  Future<void> _loadUserName() async {
    // Get the current user's UID
    String? uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid != null) {
      // Retrieve the user's document from Firestore
      DocumentSnapshot<Map<String, dynamic>> userDoc =
          await FirebaseFirestore.instance.collection('Users').doc(uid).get();

      // Get the name from the user's document
      String? userName = userDoc.data()?['name'];

      if (userName != null) {
        setState(() {
          _userName = userName;
        });
      }
    }
  }

  void _signOut(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      Navigator.pushNamedAndRemoveUntil(
          context, LoginScreen2.routeName, (route) => false);
    } catch (e) {
      print('Error signing out: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Column(
        children: [
          //we will divide the screen into two parts
          //fixed height for first half
          Container(
            //color: kSecondaryColor,
            //width: 100.0.w,
            //height: 40,
            width: MediaQuery.of(context).size.width * 1,
            height: MediaQuery.of(context).size.height / 3.5, // originally 2.5
            padding: EdgeInsets.all(kDefaultPadding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        StudentName(
                          studentName: _userName ?? 'Loading...',
                        ),
                        //kHalfSizedBox,
                        sizedBox,
                        StudentClass(studentClass: 'Class X-II  | Roll no: 12'),
                        //kHalfSizedBox,
                        sizedBox,
                        kHalfSizedBox,
                        StudentYear(studentYear: '2023-2024'),
                      ],
                    ),
                    kHalfSizedBox,
                    StudentPicture(
                        picAddress: 'assets/icons/profileIcon.png',
                        onPress: () {
                          // go to profile detail screen here
                          Navigator.pushNamed(
                              context, NewProfileScreen.routeName);
                        }),
                  ],
                ),
                sizedBox,
                /*
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    StudentDataCard(
                      onPress: () {
                        //go to attendance screen
                      },
                      title: 'Attendance',
                      value: '90.02%',
                    ),
                    StudentDataCard(
                      onPress: () {
                        //go to fee due screen
                        Navigator.pushNamed(context, FeeScreen.routeName);
                      },
                      title: 'Fees Due',
                      value: '7\Rs.',
                    ),
                  ],
                )*/
              ],
            ),
          ),

          //other will use all the remaining height of screen
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width, //100,
              decoration: BoxDecoration(
                  color: kOtherColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(kDefaultPadding * 3),
                    topRight: Radius.circular(kDefaultPadding * 3),
                  )
                  //borderRadius: kTopBorderRadius,
                  ),
              child: SingleChildScrollView(
                //for padding
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        /*HomeCard(
                          onPress: () {},
                          icon: 'assets/icons/quiz.svg',
                          title: 'Take Quiz',
                        ),*/
                        HomeCard(
                          onPress: () {
                            //go to assignment screen here
                            Navigator.pushNamed(
                                context, NewProfileScreen.routeName);
                          },
                          icon: 'assets/icons/resume.svg',
                          title: 'Profile',
                        ),
                        HomeCard(
                          onPress: () {
                            //go to assignment screen here
                            Navigator.pushNamed(
                                context, AssignmentScreen.routeName);
                          },
                          icon: 'assets/icons/assignment.svg',
                          title: 'Assignments',
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        HomeCard(
                          onPress: () {
                            Navigator.pushNamed(
                                context, HolidayScreen.routeName);
                          },
                          icon: 'assets/icons/holiday.svg',
                          title: 'Holidays',
                        ),
                        HomeCard(
                          onPress: () {
                            Navigator.pushNamed(
                                context, TimetableScreen.routeName);
                          },
                          icon: 'assets/icons/timetable.svg',
                          title: 'Time Table',
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        /*HomeCard(
                          onPress: () {},
                          icon: 'assets/icons/result.svg',
                          title: 'Result',
                        ),*/
                        HomeCard(
                          onPress: () {
                            Navigator.pushNamed(
                                context, DateSheetScreen.routeName);
                          },
                          icon: 'assets/icons/datesheet.svg',
                          title: 'Exam TimeTable',
                        ),
                        HomeCard(
                          onPress: () {
                            Navigator.pushNamed(context, FaqScreen.routeName);
                          },
                          icon: 'assets/icons/ask.svg',
                          title: 'FAQ',
                        ),
                        /*HomeCard(
                          onPress: () {
                            Navigator.pushNamed(context, FeeScreen.routeName);
                          },
                          icon: 'assets/icons/event.svg',
                          title: 'Fee',
                        ),*/
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        /*
                        HomeCard(
                          onPress: () {},
                          icon: 'assets/icons/lock.svg',
                          title: 'Change\nPassword',
                        ),*/
                        HomeCard(
                          onPress: () {
                            //Navigator.pushNamed(
                            //context, LoginScreen2.routeName);
                            _signOut(context);
                          },
                          icon: 'assets/icons/logout.svg',
                          title: 'Logout',
                        ),
                        /*HomeCard(
                          onPress: () {},
                          icon: 'assets/icons/gallery.svg',
                          title: 'Gallery',
                        ),*/
                      ],
                    ),
                    /*Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        HomeCard(
                          onPress: () {},
                          icon: 'assets/icons/resume.svg',
                          title: 'Leave\nApplication',
                        ),

                        /*HomeCard(
                          onPress: () {},
                          icon: 'assets/icons/lock.svg',
                          title: 'Change\nPassword',
                        ),*/
                      ],
                    ), */

                    //Logout button
                    /*Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        HomeCard(
                          onPress: () {
                            //Navigator.pushNamed(
                            //context, LoginScreen2.routeName);
                            _signOut(context);
                          },
                          icon: 'assets/icons/logout.svg',
                          title: 'Logout',
                        ),
                      ],
                    ),*/
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeCard extends StatelessWidget {
  const HomeCard(
      {Key? key,
      required this.onPress,
      required this.icon,
      required this.title})
      : super(key: key);
  final VoidCallback onPress;
  final String icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPress,
      child: Container(
        margin: EdgeInsets.only(top: kDefaultPadding * 2),
        width: MediaQuery.of(context).size.width / 2.5,
        height: MediaQuery.of(context).size.height / 6,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(kDefaultPadding / 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon,
              height: MediaQuery.of(context).size.height * 0.07,
              width: MediaQuery.of(context).size.width * 0.01,
              //height: 30,
              //width: 50,
              //height: SizerUtil.deviceType == DeviceType.tablet ? 30.sp : 40.sp,
              //width: SizerUtil.deviceType == DeviceType.tablet ? 30.sp : 40.sp,
              /*height: DevType.screenType == ScreenType.tablet
                  ? 30
                  : 40, //30.sp : 40.sp,
              width: DevType.screenType == ScreenType.tablet
                  ? 30
                  : 40, //30.sp : 40.sp,  */
              color: kOtherColor,
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.subtitle2,
            ),
          ],
        ),
      ),
    );
  }
}
