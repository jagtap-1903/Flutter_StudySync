import 'package:flutter/material.dart';
import 'package:demo_app/constants.dart';

class HolidayScreen extends StatelessWidget {
  HolidayScreen({Key? key}) : super(key: key);
  static String routeName = 'HolidayScreen';

  // Dummy list of holiday names
  final List<String> holidays = [
    'New Year\'s Day : 1 January',
    'Independence Day: 15 August',
    'Christmas Day: 25 December',
    // Add more holidays as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Holidays'),
        backgroundColor: kPrimaryColor,
      ),
      body: ListView.builder(
        itemCount: holidays.length,
        itemBuilder: (context, index) {
          final holidayName = holidays[index];
          return ListTile(
            title: Text(holidayName),
            leading: Icon(Icons.calendar_today),
            // You can add more details here if needed
            onTap: () {
              // Handle tap on holiday item
            },
          );
        },
      ),
    );
  }
}
