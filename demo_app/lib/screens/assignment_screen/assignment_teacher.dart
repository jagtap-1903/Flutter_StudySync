import 'package:demo_app/constants.dart';
import 'package:demo_app/screens/assignment_screen/data/assignment_data.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AssignmentTeacherScreen extends StatefulWidget {
  const AssignmentTeacherScreen({Key? key}) : super(key: key);
  static String routeName = 'AssignmentTeacherScreen';
  @override
  _AssignmentTeacherScreenState createState() =>
      _AssignmentTeacherScreenState();
}

class _AssignmentTeacherScreenState extends State<AssignmentTeacherScreen> {
  late TextEditingController _subjectNameController;
  late TextEditingController _topicNameController;
  late TextEditingController _lastDateController;

  @override
  void initState() {
    super.initState();
    _subjectNameController = TextEditingController();
    _topicNameController = TextEditingController();
    _lastDateController = TextEditingController();
  }

  @override
  void dispose() {
    _subjectNameController.dispose();
    _topicNameController.dispose();
    _lastDateController.dispose();
    super.dispose();
  }

  Future<void> _saveAssignment() async {
    // Get the assignment data from the text controllers
    String subjectName = _subjectNameController.text;
    String topicName = _topicNameController.text;
    String lastDate = _lastDateController.text;

    // Create a map containing the assignment data
    Map<String, dynamic> assignmentData = {
      'subjectName': subjectName,
      'topicName': topicName,
      'lastDate': lastDate,
    };

    try {
      // Add the assignment data to the Firestore collection
      await FirebaseFirestore.instance
          .collection('Assignments')
          .add(assignmentData);

      // Show a success message or navigate to another screen
      // For example:
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Assignment added successfully!'),
        ),
      );
    } catch (error) {
      // Show an error message if something goes wrong
      // For example:
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to add assignment: $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Assignments'),
        backgroundColor: kPrimaryColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subject Name',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextField(
              controller: _subjectNameController,
              decoration: InputDecoration(
                hintText: 'Enter subject name',
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Topic Name',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextField(
              controller: _topicNameController,
              decoration: InputDecoration(
                hintText: 'Enter topic name',
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Last Date',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextField(
              controller: _lastDateController,
              decoration: InputDecoration(
                hintText: 'Enter last date',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveAssignment,
              /*() {
                
                // Add your logic to save the assignment data here
                String subjectName = _subjectNameController.text;
                String topicName = _topicNameController.text;
                String lastDate = _lastDateController.text;

                // Now you can use this data to save the assignment
                
              },*/
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}



/*
// ORIGINAL CODE STARTS HERE !!!!!
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Assignments'),
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                  color: kOtherColor,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(kDefaultPadding),
                      topRight: Radius.circular(kDefaultPadding))),
              child: ListView.builder(
                padding: EdgeInsets.all(kDefaultPadding),
                itemCount: assignment.length,
                itemBuilder: (context, int index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: kDefaultPadding),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(kDefaultPadding),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(kDefaultPadding),
                              color: kOtherColor,
                              boxShadow: [
                                BoxShadow(
                                  color: kTextLightColor,
                                  blurRadius: 2.0,
                                )
                              ]),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 100,
                                height: 30.0,
                                decoration: BoxDecoration(
                                  color: kSecondaryColor.withOpacity(0.4),
                                  borderRadius:
                                      BorderRadius.circular(kDefaultPadding),
                                ),
                                child: Center(
                                  child: Text(
                                    assignment[index].subjectName,
                                    style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w400,
                                      color: kPrimaryColor,
                                    ),
                                  ),
                                ),
                              ),
                              kHalfSizedBox,
                              Text(
                                assignment[index].topicName,
                                style: TextStyle(
                                  color: kTextBlackColor,
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              kHalfSizedBox,
                              AssignmentDetailRow(
                                  title: 'Assign Date',
                                  statusValue: assignment[index].assignDate),
                              kHalfSizedBox,
                              AssignmentDetailRow(
                                  title: 'Last Date',
                                  statusValue: assignment[index].lastDate),
                              kHalfSizedBox,
                              AssignmentDetailRow(
                                  title: 'Status',
                                  statusValue: assignment[index].status),
                              kHalfSizedBox,
                              GestureDetector(
                                child: Container(
                                  width: double.infinity,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [kSecondaryColor, kPrimaryColor],
                                      begin: const FractionalOffset(0.0, 0.0),
                                      end: const FractionalOffset(0.5, 0.0),
                                      stops: [0.0, 1.0],
                                      tileMode: TileMode.clamp,
                                    ),
                                    borderRadius:
                                        BorderRadius.circular(kDefaultPadding),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Submit',
                                      style: Theme.of(context)
                                          .textTheme
                                          .subtitle2!
                                          .copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16.0),
                                    ),
                                  ),
                                ),
                              )

                              //use condition here to display button
                              /*if (assignment[index].status == 'Pending')
                                //then show the button
                                AssignmentButton(
                                  onPress: () {
                                    //submit here
                                  },
                                  title: 'To be Submitted',
                                )*/
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}

class AssignmentDetailRow extends StatelessWidget {
  const AssignmentDetailRow(
      {Key? key, required this.title, required this.statusValue})
      : super(key: key);
  final String title;
  final String statusValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w400,
              color: kTextLightColor),
        ),
        Text(
          statusValue,
          style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              color: kTextBlackColor),
        ),
      ],
    );
  }
}


/*
class AssignmentButton extends StatelessWidget {
  const AssignmentButton({Key? key, required this.title, required this.onPress})
      : super(key: key);
  final String title;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        width: double.infinity,
        height: 40.0,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [kSecondaryColor, kPrimaryColor],
            begin: const FractionalOffset(0.0, 0.0),
            end: const FractionalOffset(0.5, 0.0),
            stops: [0.0, 1.0],
            tileMode: TileMode.clamp,
          ),
          borderRadius: BorderRadius.circular(kDefaultPadding),
        ),
        child: Center(
          child: Text(
            title,
            style: Theme.of(context)
                .textTheme
                .subtitle2!
                .copyWith(fontWeight: FontWeight.w500, fontSize: 16.0),
          ),
        ),
      ),
    );
  }
} */



//ORIGINAL CODE ENDS HERE !!!!
*/
