import 'package:flutter/material.dart';

class AssignmentData {
  final String subjectName;
  final String topicName;
  final String assignDate;
  final String lastDate;
  final String status;

  AssignmentData(this.subjectName, this.topicName, this.assignDate,
      this.lastDate, this.status);
}

List<AssignmentData> assignment = [
  AssignmentData('AIML', 'Nash Equilibrium', '22/2/24', '21/3/24', 'Pending'),
  AssignmentData(
      'SPCC', 'Compiler Construction', '27/2/24', '10/3/24', 'Submitted'),
  AssignmentData('CSS', 'Kerberos', '21/2/24', '18/3/24', 'Pending'),
  AssignmentData(
      'subjectName', 'topicName', 'assignDate', 'lastDate', 'status'),
];
