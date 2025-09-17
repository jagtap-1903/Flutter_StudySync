import 'package:demo_app/constants.dart';
import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({Key? key}) : super(key: key);
  static String routeName = 'FaqScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        title: Text('FAQ'),
        backgroundColor: kPrimaryColor,
      ),
      body: ListView(
        children: [
          FAQItem(
            question: 'How do I log in to the student education portal?',
            answer:
                'You can log in using your registered email address and password. If you\'re a new user, you can sign up for an account.',
          ),
          FAQItem(
            question: 'Can I update my profile information on the portal?',
            answer:
                'Yes, you can update your profile information, including personal details and academic records, on the portal.',
          ),
          FAQItem(
            question: 'How do I access my assignments on the portal?',
            answer:
                'You can access your assignments by navigating to the assignment screen on the portal. Here, you can view and submit your assignments.',
          ),
          FAQItem(
            question: 'Is there a fee payment feature available on the portal?',
            answer:
                'Yes, the portal provides a fee payment feature that allows you to view and pay your fees online.',
          ),
          FAQItem(
            question:
                'Can I see the datesheet for upcoming exams on the portal?',
            answer:
                'Yes, you can view the datesheet for upcoming exams on the portal to stay updated on the exam schedule.',
          ),
          FAQItem(
            question: 'How secure is the student education portal?',
            answer:
                'The portal uses Firebase authentication to ensure secure access, protecting your sensitive information.',
          ),
          FAQItem(
            question:
                'Can teachers communicate with students through the portal?',
            answer:
                'Yes, teachers can communicate with students through the portal, enabling better collaboration and engagement.',
          ),
          FAQItem(
            question:
                'Is there a feature for personalized learning on the portal?',
            answer:
                'Yes, the portal provides access to academic resources and materials for personalized learning based on your needs and preferences.',
          ),
          FAQItem(
            question: 'How can I reset my password if I forget it?',
            answer:
                'You can reset your password by clicking on the "Forgot Password" link on the login page and following the instructions.',
          ),
          FAQItem(
            question:
                'Can I use the student education portal on multiple devices?',
            answer:
                'Yes, you can access the portal on multiple devices, including smartphones, tablets, and computers, for a seamless experience.',
          ),
        ],
      ),
    );
  }
}

class FAQItem extends StatelessWidget {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        title: Text(question),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(answer),
          ),
        ],
      ),
    );
  }
}
