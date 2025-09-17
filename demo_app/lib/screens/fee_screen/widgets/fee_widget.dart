// fee_widget
import 'package:demo_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:demo_app/screens/fee_screen/data/fee_data.dart';
import 'package:demo_app/screens/fee_screen/fee_screen.dart';

class FeeButton extends StatelessWidget {
  const FeeButton(
      {Key? key,
      required this.title,
      required this.iconData,
      required this.onPress,
      required this.tileMode})
      : super(key: key);
  final String title;
  final IconData iconData;
  final VoidCallback onPress;
  final TileMode tileMode;
  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onPress,
        child: Container(
            width: double.infinity,
            height: 40.0,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [kSecondaryColor, kPrimaryColor],
                    begin: const FractionalOffset(0.0, 0.0),
                    end: const FractionalOffset(0.0, 0.0),
                    stops: [0.0, 1.0],
                    tileMode: TileMode.clamp), //LinearGradient
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(kDefaultPadding),
                  bottomLeft: Radius.circular(kDefaultPadding),
                ) //BorderRadius.only
                ), //BoxDecoration
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(
                title,
                style: Theme.of(context).textTheme.subtitle2!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.0,
                    ),
              ), //Text
              Icon(
                iconData,
                color: kOtherColor,
                size: 30.0,
              ), //icon
            ] //children
                ) //row
            ) //container
        );
  }
}

class FeeDetailRow extends StatelessWidget {
  const FeeDetailRow({Key? key, required this.title, required this.statusValue})
      : super(key: key);
  final String title;
  final String statusValue;
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(
        title,
        style: Theme.of(context).textTheme.subtitle2!.copyWith(
              fontSize: 14.0,
              color: kTextLightColor,
            ),
      ), //Text
      Text(statusValue,
          style: Theme.of(context).textTheme.subtitle2!.copyWith(
                fontSize: 14.0,
                color: kTextBlackColor,
                fontWeight: FontWeight.w600,
              )),
    ]); //Row entire closure
  }
}
