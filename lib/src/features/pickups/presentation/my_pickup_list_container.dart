import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

class MyPickupListContainer extends StatelessWidget {
  const MyPickupListContainer({
    super.key,
    this.imageIcon = 'assets/images/Check Mark.png',
    this.iconDescription = 'Completed',
    this.iconDescriptionColor = paintGreen,
    this.header = 'Plastic waste',
    this.headerNumber = '567',
    this.pickupDate = 'Mon,21 Jan 2016',
    this.pickupAddress = '(GW-5670-6689) Rockville Street, Ablekuma-Accra,',
    this.pickUpDuration = 'All Day'
  });

  final String imageIcon;
  final String iconDescription;
  final Color iconDescriptionColor;
  final String header;
  final String headerNumber;
  final String pickupDate;
  final String pickupAddress;
  final String pickUpDuration;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: pdAll10,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: lightGrey),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(imageIcon),
              gpw10,
              Text(
                iconDescription,
                style: TextStyle(color: iconDescriptionColor),
              ),
              Spacer(flex: 1),
              Text('#GO $headerNumber'),
            ],
          ),
          Text(header, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Row(
            children: [
              Expanded(child: Row(
                children: [
                  Icon(Icons.calendar_month_outlined),
                  gpw10,
                  Text(pickupDate, style: TextStyle(color: darkGreen),)
                ],
              )),
              gpw10,
              Text(pickUpDuration, style: TextStyle(color: darkGreen),)
            ],
          ),
         Row(
           children: [
             Icon(Icons.location_on_outlined),
             gpw10,
             Expanded(child: Text(pickupAddress, style: TextStyle(color: darkGreen),))
           ],
         )
        ],
      ),
    );
  }
}
