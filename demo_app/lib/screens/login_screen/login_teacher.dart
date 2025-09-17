import 'package:demo_app/components/custom_buttons.dart';
import 'package:demo_app/constants.dart';
import 'package:demo_app/screens/home_screen/admin_screen.dart';
import 'package:demo_app/screens/home_screen/home_screen.dart';
import 'package:demo_app/screens/signup_screen/signup_screen.dart';
import 'package:demo_app/screens/user_screen/user_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';

late bool _passwordVisible;

class LoginScreenTeacher extends StatefulWidget {
  const LoginScreenTeacher({Key? key}) : super(key: key);
  static String routeName = 'LoginScreenTeacher';

  @override
  State<LoginScreenTeacher> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreenTeacher> {
  final _formkey = GlobalKey<FormState>();
  late bool _passwordVisible;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _passwordVisible = true;
  }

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

  Future<void> signIn(String email, String password) async {
    try {
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Successfully signed in, navigate to home screen
      Navigator.pushNamedAndRemoveUntil(
          context, AdminScreen.routeName, (route) => false);
    } on FirebaseAuthException catch (e) {
      // Handle sign-in errors
      if (e.code == 'user-not-found') {
        _showErrorDialog('No user found with this email.');
      } else if (e.code == 'wrong-password') {
        _showErrorDialog('Invalid password.');
      } else {
        _showErrorDialog('Error: ${e.message}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: kSecondaryColor,
        appBar: AppBar(
          backgroundColor: kSecondaryColor,
          title: Text('Login'),
          // Adding back button to navigate to previous screen
          /*leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ), */
        ),
        body: ListView(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 2.8,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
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
                      Text('Hi ',
                          style: Theme.of(context).textTheme.bodyText1!),
                      //.copyWith(fontWeight: FontWeight.w200)),
                      Text('Teacher',
                          style: Theme.of(context).textTheme.bodyText1),
                    ],
                  ),
                  SizedBox(height: kDefaultPadding / 6),
                  Text('Log in to continue',
                      style: Theme.of(context).textTheme.subtitle2),
                ],
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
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
                child: Column(
                  children: [
                    Form(
                      key: _formkey,
                      child: Column(
                        children: [
                          SizedBox(height: kDefaultPadding),
                          buildEmailField(),
                          SizedBox(height: kDefaultPadding),
                          buildPasswordField(),
                          SizedBox(height: kDefaultPadding),
                          DefaultButton(
                            onPress: () {
                              if (_formkey.currentState!.validate()) {
                                signIn(emailController.text,
                                    passwordController.text);
                              }
                            },
                            title: 'Login',
                            iconData: Icons.arrow_forward_outlined,
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, SignupScreen.routeName);
                            },
                            child: Text(
                              'Don\'t have an account? Click here to Sign Up',
                              style: TextStyle(
                                  color: kPrimaryColor, fontSize: 15.0),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, UserScreen.routeName);
                            },
                            child: Text(
                              'Not a Teacher? Click here',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: kPrimaryColor,
                                fontSize: 15.0,
                              ),
                            ),
                          ),
                          SizedBox(height: kDefaultPadding),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              'Forgot Password',
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                color: kPrimaryColor,
                                fontSize: 15.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextFormField buildEmailField() {
    return TextFormField(
      textAlign: TextAlign.start,
      keyboardType: TextInputType.emailAddress,
      controller: emailController,
      style: TextStyle(
          color: kTextBlackColor, fontSize: 17.0, fontWeight: FontWeight.w300),
      decoration: InputDecoration(
        labelText: 'Email',
        floatingLabelBehavior: FloatingLabelBehavior.always,
        isDense: true,
      ),
      validator: (value) {
        RegExp regExp = RegExp(emailPattern);
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        } else if (!regExp.hasMatch(value)) {
          return 'Please enter a valid email address';
        }
        return null;
      },
    );
  }

  TextFormField buildPasswordField() {
    return TextFormField(
      obscureText: _passwordVisible,
      controller: passwordController,
      textAlign: TextAlign.start,
      keyboardType: TextInputType.visiblePassword,
      style: TextStyle(
          color: kTextBlackColor, fontSize: 17.0, fontWeight: FontWeight.w300),
      decoration: InputDecoration(
        labelText: 'Password',
        floatingLabelBehavior: FloatingLabelBehavior.always,
        isDense: true,
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _passwordVisible = !_passwordVisible;
            });
          },
          icon: Icon(
            _passwordVisible
                ? Icons.visibility_off_outlined
                : Icons.visibility_off_outlined,
          ),
          iconSize: kDefaultPadding,
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        } else if (value.length < 5) {
          return 'Password must be at least 5 characters long';
        }
        return null;
      },
    );
  }
}
