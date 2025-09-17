import 'package:demo_app/constants.dart';
import 'package:demo_app/routes.dart';
import 'package:demo_app/screens/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  //const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School App',
      //Light theme
      theme: ThemeData.light().copyWith(
        //scaffold default colour
        scaffoldBackgroundColor: kPrimaryColor,
        primaryColor: kPrimaryColor,
        //we use google fonts sourceSansPro
        textTheme: GoogleFonts.sourceSans3TextTheme(Theme.of(context).textTheme)
            .apply()
            .copyWith(
                //custom Text for bodyText1
                bodyText1: TextStyle(
                    color: kTextWhiteColor,
                    fontSize: 35.0,
                    fontWeight: FontWeight.bold),
                subtitle2: TextStyle(
                    color: kTextWhiteColor,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w300)),

        //input decoration theme for the whole app
        inputDecorationTheme: InputDecorationTheme(
            //label style for formfield
            labelStyle:
                TextStyle(fontSize: 15.0, color: kTextLightColor, height: 0.5),
            //hint style
            hintStyle:
                TextStyle(fontSize: 16.0, color: kTextBlackColor, height: 0.5),
            //we use underlying input border, not outline
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: kTextLightColor, width: 0.7),
            ),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: kTextLightColor),
            ),
            disabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: kTextLightColor),
            ),
            //on focus change colour
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: kPrimaryColor,
              ),
            ),
            //colour changes when user enter wrong info
            //we will use indicators for this process
            errorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: kErrorBorderColor, width: 1.2),
            ),
            //same on focus error colour
            focusedErrorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: kErrorBorderColor, width: 1.2),
            )),
      ),
      //initial route is splash screen
      //mean first screen
      initialRoute: SplashScreen.routeName,
      //defines the routes file here in order to access the routes anywhere all over the project
      routes: routes,
    );
  }
}
