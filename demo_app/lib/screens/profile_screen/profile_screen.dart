import 'package:demo_app/constants.dart';
import 'package:demo_app/device.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_sizer/flutter_sizer.dart';
//import 'package:demo_app/device.dart';
//import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

enum ScreenType { mobile, tablet, desktop }

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({Key? key}) : super(key: key);
  static String routeName = 'OldProfileScreen';

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<MyProfileScreen> {
  String? _userName;

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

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

  @override
  Widget build(BuildContext context) {
    //initialize the device class
    DevType.initialize();

    return Scaffold(
      //app bar theme for tablet
      appBar: AppBar(
        title: Text('My Profile'),
        actions: [
          InkWell(
            onTap: () {
              //send report to school management, in case if you want some changes to your profile
            },
            child: Container(
              padding: EdgeInsets.only(right: kDefaultPadding / 2),
              child: Row(
                children: [
                  Icon(Icons.report_gmailerrorred_outlined),
                  kHalfWidthSizedBox,
                  Text(
                    'Report',
                    style: Theme.of(context).textTheme.subtitle2,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      //originally commented out portion starts below
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(kDefaultPadding * 2),
                bottomLeft: Radius.circular(kDefaultPadding * 2),
              ),
            ),

            /*   //commenting out for experimenting !!!
      body: Container(
        color: kOtherColor,
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width * 1, //100.w,
              //height: SizerUtil.deviceType == DeviceType.tablet ? 19.h : 15.h,
              height: DevType.screenType == ScreenType.tablet
                  ? MediaQuery.of(context).size.height * 1
                  : MediaQuery.of(context).size.height * 0.15,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: kBottomBorderRadius,
              ),  */

            //originally commented out portion starts below

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  maxRadius: 50.0,
                  minRadius: 50.0,
                  backgroundColor: kSecondaryColor,
                  backgroundImage:
                      AssetImage('assets/images/student_profile.jpeg'),
                ),

                //Commenting out for experimenting  !!!!!
                /*
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius:
                        //SizerUtil.deviceType == DeviceType.tablet ? 12.w : 13.w,
                        DevType.screenType == ScreenType.tablet
                            ? MediaQuery.of(context).size.width * 0.12
                            : MediaQuery.of(context).size.width * 0.13,
                    backgroundColor: kSecondaryColor,
                    backgroundImage:
                        AssetImage('assets/images/student_profile.jpeg'),
                  ),
                  */

                //sixedBox,
                //Column(
                //crossAxisAlignment: CrossAxisAlignment.start,
                //mainAxisAlignment: MainAxisAlignment.center,
                //children:[
                //Text(
                //'Aisha Mirza',
                //style:Theme.of(context.textTheme.subtitle1,
                //),
                //Text(
                //'Class X-II A | Roll no. 12',
                //style:Theme.of(context.textTheme.subtitle2!.copywith(
                //fontSize: 14.0),
                //),
                //),
                //],
                //)
                //],
                //),
                //),
                kWidthSizedBox,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$_userName',
                      style: Theme.of(context).textTheme.subtitle1,
                    ),
                    Text('Class X-II  | Roll no: 12',
                        style: Theme.of(context).textTheme.subtitle2),
                  ],
                )
              ],
            ),
          ),
          //])
          sizedBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ProfileDetailRow(
                  title: 'Registration Number', value: '2020-ASDF-2021'),
              ProfileDetailRow(title: 'Academic Year', value: '2020-2021'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ProfileDetailRow(title: 'Admission Class', value: 'X-II'),
              ProfileDetailRow(title: 'Admission Number', value: '000126'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ProfileDetailRow(
                  title: 'Date of Admission', value: '1 Aug, 2020'),
              ProfileDetailRow(title: 'Date of Birth', value: '3 May 1998'),
            ],
          ),
          sizedBox,
          ProfileDetailColumn(
            title: 'Email',
            value: 'aisha12@gmail.com',
          ),
          ProfileDetailColumn(
            title: 'Father Name',
            value: 'John Godbole',
          ),
          ProfileDetailColumn(
            title: 'Mother Name',
            value: 'Angelica Godbole',
          ),
          ProfileDetailColumn(
            title: 'Phone Number',
            value: '+923066666666',
          ),
        ],
      ),
      //),
    );
  }
}

class ProfileDetailRow extends StatelessWidget {
  const ProfileDetailRow({Key? key, required this.title, required this.value})
      : super(key: key);
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.4,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      color: kTextBlackColor,
                      //fontSize: SizerUtil.deviceType == DeviceType.tablet
                      fontSize: DevType.screenType == ScreenType.tablet
                          ? MediaQuery.of(context).size.height * 0.07
                          : MediaQuery.of(context).size.width *
                              0.09, // 7.sp : 9.sp,
                    ),
              ),
              kHalfSizedBox,
              Text(value, style: Theme.of(context).textTheme.caption),
              kHalfSizedBox,
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.35,
                child: Divider(
                  thickness: 1.0,
                ),
              ),
            ],
          ),
          Icon(
            Icons.lock_outline,
            size: MediaQuery.of(context).size.width * 0.40, //.sp,
          ),
        ],
      ),
    );
  }
}

class ProfileDetailColumn extends StatelessWidget {
  const ProfileDetailColumn(
      {Key? key, required this.title, required this.value})
      : super(key: key);
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.subtitle1!.copyWith(
                      color: kTextBlackColor,
                      //fontSize: SizerUtil.deviceType == DeviceType.tablet
                      fontSize: DevType.screenType == ScreenType.tablet
                          ? MediaQuery.of(context).size.width * 0.07 //.sp
                          : MediaQuery.of(context).size.width * 0.11, //.sp,
                    ),
              ),
              kHalfSizedBox,
              Text(value, style: Theme.of(context).textTheme.caption),
              kHalfSizedBox,
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.92, //.w,
                child: Divider(
                  thickness: 1.0,
                ),
              )
            ],
          ),
          Icon(
            Icons.lock_outline,
            size: MediaQuery.of(context).size.height * 0.10, //.sp,
          ),
        ],
      ),
    );
  }
}
