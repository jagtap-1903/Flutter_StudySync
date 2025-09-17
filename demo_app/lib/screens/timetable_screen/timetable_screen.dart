import 'package:flutter/material.dart';
import 'package:demo_app/constants.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({Key? key}) : super(key: key);
  static String routeName = 'TimetableScreen';

  @override
  _TimetableScreenState createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  double _scale = 1.0;
  double _previousScale = 1.0;
  double _minScale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Timetable'),
        backgroundColor: kPrimaryColor,
      ),
      body: Center(
        child: GestureDetector(
          onScaleStart: (ScaleStartDetails details) {
            _previousScale = _scale;
          },
          onScaleUpdate: (ScaleUpdateDetails details) {
            setState(() {
              _scale = _previousScale * details.scale;
              _scale = _scale.clamp(
                  _minScale, double.infinity); // Limit to minimum scale
            });
          },
          onDoubleTap: () {
            setState(() {
              if (_scale != _minScale) {
                _scale = _minScale; // Reset scale to minimum if not already
              } else {
                _scale = 3.0; // Zoom in on double tap
              }
            });
          },
          child: Transform.scale(
            scale: _scale,
            child: Image.asset(
              'assets/images/TT.jpg', // Adjust the image path as necessary
              fit: BoxFit.contain, // Adjust the fit as necessary
            ),
          ),
        ),
      ),
    );
  }
}
