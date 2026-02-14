import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';

class LocationIndicator extends StatelessWidget {
  const LocationIndicator({
    super.key,
    this.backgroundColor = paintGreen,
    required this.data,
  });

  final Color backgroundColor;
  final String data;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(radius: 5, backgroundColor: paintGreen),
        gpw10,
        Text(data),
      ],
    );
  }
}
