import 'package:demo_app/constants.dart';
import 'package:demo_app/routes.dart';
import 'package:demo_app/screens/signup_screen/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:demo_app/screens/signup_screen/signup_teacher.dart';

/*
void main() {
  runApp(MyApp());
}*/

class UserScreen extends StatelessWidget {
  const UserScreen({Key? key}) : super(key: key);
  static String routeName = 'UserScreen';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: UserTypeSelectionScreen(),
      routes: routes,
    );
  }
}

class UserTypeSelectionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          kSecondaryColor, //Colors.blue, // Set background color here
      appBar: AppBar(
        title: Text('User'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                /*Navigator.pushNamedAndRemoveUntil(
                    context, SignupScreen.routeName, (route) => false);*/
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => SignupScreen()),
                );
              },
              child: Text('I am a Student'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                    context, SignupScreenTeacher.routeName, (route) => false);

                /*Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => SignupScreenTeacher(),
                  ),
                );*/
              },
              child: Text('I am a Teacher'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
class StudentLoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // Set background color here
      appBar: AppBar(
        title: Text('Student Login'),
      ),
      body: Center(
        child: Text(
          'Student Login Screen',
          style: TextStyle(color: Colors.white), // Set text color to contrast
        ),
      ),
    );
  }
}

class TeacherLoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue, // Set background color here
      appBar: AppBar(
        title: Text('Teacher Login'),
      ),
      body: Center(
        child: Text(
          'Teacher Login Screen',
          style: TextStyle(color: Colors.white), // Set text color to contrast
        ),
      ),
    );
  }
} */
