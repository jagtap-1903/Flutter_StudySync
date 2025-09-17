import 'package:flutter/material.dart';
import 'package:demo_app/constants.dart';
import 'package:demo_app/screens/fee_screen/data/fee_data.dart';
import 'package:demo_app/screens/fee_screen/widgets/fee_widget.dart';

class FeeScreen extends StatelessWidget {
  const FeeScreen({Key? key}) : super(key: key);
  static String routeName = 'FeeScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fee'),
      ), //AppBar
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(kDefaultPadding),
                  topRight: Radius.circular(kDefaultPadding),
                ), //BorderRadius.only
                color: kOtherColor,
              ), // boxdecoration
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.all(kDefaultPadding),
                itemCount: fee.length,
                itemBuilder: (context, int index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: kDefaultPadding),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(kDefaultPadding),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(kDefaultPadding),
                            ), //borderRadius
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: kTextLightColor,
                                blurRadius: 2.0,
                              ), //BoxShadow
                            ], //boxShadow
                          ), //BoxDecoration
                          child: Column(
                            children: [
                              FeeDetailRow(
                                title: 'Receipt No',
                                statusValue: fee[index].receiptNo,
                              ), //feeDetailRow
                              SizedBox(
                                height: kDefaultPadding,
                                child: Divider(
                                  thickness: 1.0,
                                ), //divider
                              ), //sizedBox
                              FeeDetailRow(
                                title: 'Month',
                                statusValue: fee[index].month,
                              ), //feedetailedrow
                              SizedBox(
                                height: kDefaultPadding,
                                child: Divider(
                                  thickness: 1.0,
                                ), //divider
                              ), //sizedBox
                              FeeDetailRow(
                                title: 'Payment date',
                                statusValue: fee[index].date,
                              ), //feedetailrow
                              SizedBox(
                                height: kDefaultPadding,
                                child: Divider(
                                  thickness: 1.0,
                                ), //divider
                              ), //sizedBox
                              FeeDetailRow(
                                title: 'Status',
                                statusValue: fee[index].paymentStatus,
                              ), //feedetailrow
                              SizedBox(
                                height: kDefaultPadding,
                                child: Divider(
                                  thickness: 1.0,
                                ), //divider
                              ), //sizedBox
                              FeeDetailRow(
                                title: 'Total amount',
                                statusValue: fee[index].totalAmount,
                              ), //feedetailrow
                            ], //children inside column
                          ), // column
                        ), //container
                        InkWell(
                          child: Container(
                            width: double.infinity,
                            height: 40.0,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [kSecondaryColor, kPrimaryColor],
                                begin: const FractionalOffset(0.0, 0.0),
                                end: const FractionalOffset(0.0, 0.0),
                                stops: [0.0, 1.0],
                                tileMode: TileMode.clamp,
                              ), //LinearGradient
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(kDefaultPadding),
                                bottomLeft: Radius.circular(kDefaultPadding),
                              ), //BorderRadius.only
                            ), //BoxDecoration
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'PayNow',
                                  style: Theme.of(context)
                                      .textTheme
                                      .subtitle2!
                                      .copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16.0,
                                      ),
                                ), //Text
                                Icon(
                                  fee[index].btnStatus == 'Paid'
                                      ? Icons.download_outlined
                                      : Icons.arrow_forward_outlined,
                                  color: kOtherColor,
                                  size: 30.0,
                                ), //icon
                              ], //children
                            ), //row
                          ), //container
                        ), //inkwell
                      ], //children inside row
                    ), //row
                  ); //Container
                },
              ), //ListView.builder
            ), //Container
          ), // expanded
        ],
      ), //column
    ); //scaffold
  }
}

class FeeDetailRow extends StatelessWidget {
  const FeeDetailRow({Key? key, required this.title, required this.statusValue})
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
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 14.0,
                color: kTextLightColor,
              ),
        ), //Text
        Text(
          statusValue,
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 14.0,
                color: kTextBlackColor,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    ); //Row entire closure
  }
}
