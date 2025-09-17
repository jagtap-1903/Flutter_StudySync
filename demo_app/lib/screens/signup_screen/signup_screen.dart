//import 'package:demo_app/components/custom_buttons.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:demo_app/components/custom_buttons.dart';
import 'package:demo_app/constants.dart';
import 'package:demo_app/screens/home_screen/admin_screen.dart';
import 'package:demo_app/screens/home_screen/home_screen.dart';
import 'package:demo_app/screens/login_screen/login_screen2.dart';
import 'package:demo_app/screens/user_screen/user_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';
//import 'package:flutter/widgets.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);
  static String routeName = 'SignupScreen';

  @override
  State<SignupScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignupScreen> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _passwordVisible = true;

  void _showErrorDialog(String errorMessage) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(errorMessage),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  /*Future<void> signUp(String email, String password) async {
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      //Store user's name in Firestore under Users collection
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(userCredential.user!.uid)
          .set({
        'name': name,
        'email': email,
      });

      // User creation successful, you can proceed with navigation or any other action
      Navigator.pushNamedAndRemoveUntil(
          context, HomeScreen.routeName, (route) => false);
    } on FirebaseAuthException catch (e) {
      // Handle sign-up errors
      if (e.code == 'email-already-in-use') {
        _showErrorDialog(
            'The email address is already in use by another account.');
      } else if (e.code == 'weak-password') {
        _showErrorDialog('The password provided is too weak.');
      } else {
        _showErrorDialog('Error: ${e.message}');
      }
    } catch (e) {
      // Handle other exceptions
      debugPrint('Error: $e');
      _showErrorDialog('An unexpected error occurred. Please try again later.');
    }
  }*/

  Future<void> signUp(String name, String email, String password) async {
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Store user's name in Firestore under Users collection
      await FirebaseFirestore.instance
          .collection("Users")
          .doc(userCredential.user!.uid)
          .set({
        "name": name,
        "email": email,
      });

      // User creation successful, you can proceed with navigation or any other action
      Navigator.pushNamedAndRemoveUntil(
          context, HomeScreen.routeName, (route) => false);
    } on FirebaseAuthException catch (e) {
      // Handle sign-up errors
      if (e.code == 'email-already-in-use') {
        _showErrorDialog(
            'The email address is already in use by another account.');
      } else if (e.code == 'weak-password') {
        _showErrorDialog('The password provided is too weak.');
      } else {
        _showErrorDialog('Error: ${e.message}');
      }
    } catch (e) {
      // Handle other exceptions
      debugPrint('Error: $e');
      _showErrorDialog('An unexpected error occurred. Please try again later.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSecondaryColor,
      appBar: AppBar(
        backgroundColor: kSecondaryColor,
        title: Text('Sign Up'),
      ),
      //body: Padding(
      body: ListView(
        //padding: EdgeInsets.all(20.0),
        //key: _formKey,
        //child: Form(
        children: [
          /*
          Container(
            //key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/StudySync.png',
                  height: 150.0,
                  width: 150.0,
                ),
                SizedBox(height: kDefaultPadding / 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Hi ', style: Theme.of(context).textTheme.bodyText1!),
                    //.copyWith(fontWeight: FontWeight.w200)),
                    Text('Student',
                        style: Theme.of(context).textTheme.bodyText1),
                  ],
                ),
                /*SizedBox(height: kDefaultPadding / 10),
                Text('Sign Up to continue',
                    style: Theme.of(context).textTheme.subtitle2),*/
              ],
            ),
          ), */
          Container(
            width: MediaQuery.of(context).size.width,
            //width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(kDefaultPadding * 3),
                topRight: Radius.circular(kDefaultPadding * 3),
              ),
              color: kOtherColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(kDefaultPadding),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Name',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: kDefaultPadding),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.0),
                    TextFormField(
                      controller: passwordController,
                      obscureText: _passwordVisible,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        suffixIcon: IconButton(
                          icon: Icon(_passwordVisible
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              _passwordVisible = !_passwordVisible;
                            });
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: kDefaultPadding),
                    DefaultButton(
                      onPress: () {
                        if (_formKey.currentState!.validate()) {
                          signUp(nameController.text, emailController.text,
                              passwordController.text);
                        }
                      },
                      title: 'Sign Up',
                      iconData: Icons.arrow_forward_outlined,
                      //child: Text('Sign Up'),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, LoginScreen2.routeName);
                      },
                      child: Text(
                        'Already have an account? Click here to login',
                        style: TextStyle(color: kPrimaryColor, fontSize: 15.0
                            //decoration: TextDecoration.underline,
                            ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, UserScreen.routeName);
                      },
                      child: Text(
                        'Not a Student? Click here',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: 15.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    //);
  }
}
