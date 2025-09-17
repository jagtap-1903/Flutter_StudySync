import 'package:demo_app/constants.dart';
import 'package:demo_app/screens/user_screen/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:flutter/src/services/asset_manifest.dart'as FlutterAssetManifest;

class SplashScreen extends StatelessWidget {
  //route name for the screen
  static String routeName = 'SplashScreen';
  @override
  Widget build(BuildContext context) {
    //we use future to go from one to another bia duration time
    Future.delayed(Duration(seconds: 5), () {
      //No return when user is on login screen and presses back,
      //the user wont be returned to the splash screen
      Navigator.pushNamedAndRemoveUntil(
          context, UserScreen.routeName, (route) => false);
    });

    //scaffold colour set to primary colour in main in our text theme
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Study',
                  style: Theme.of(context).textTheme.bodyText1!.copyWith(
                        color: kTextWhiteColor,
                        fontSize: 50.0,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 2.0,
                      ),
                ),
                Text('Sync',
                    style: GoogleFonts.pattaya(
                        fontSize: 50.0,
                        fontStyle: FontStyle.italic,
                        color: kTextWhiteColor,
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.w700)),
              ],
            ),
            Image.asset(
              'assets/images/StudySync.png',
              height: 150.0,
              width: 150.0,
            )
          ],
        ),
      ),
    );
  }
}
