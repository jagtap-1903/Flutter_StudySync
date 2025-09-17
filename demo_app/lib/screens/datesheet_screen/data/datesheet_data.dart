class DataSheet {
  final int date;
  final String monthName;
  final String subjectName;
  final String dayName;
  final String time;

  DataSheet(
      this.date, this.monthName, this.subjectName, this.dayName, this.time);
}

List<DataSheet> dateSheet = [
  DataSheet(1, 'FEB', 'SPCC', 'Monday', '9:00am'),
  DataSheet(2, 'FEB', 'CSS', 'Tuesday', '10:00am'),
  DataSheet(3, 'FEB', 'MC', 'Wednesday', '9:30am'),
  DataSheet(4, 'FEB', 'AI', 'Thursday', '11:00am'),
  DataSheet(5, 'FEB', 'QA', 'Friday', '9:00am'),
  DataSheet(6, 'FEB', 'AIML', 'Saturday', '11:00am'),
];
