import 'package:flutter/material.dart';
import 'package:garbage_out/src/common_widgets/rainbow_outline.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

class QuickAccessContainer extends StatelessWidget {
  const QuickAccessContainer({
    super.key,
    required this.data,
    required this.name,
    this.onTap,
  });

  final String name;
  final String data;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(80),
      child: Container(
        padding: pdAll10,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RainbowOutline(
              child: CircleAvatar(radius: 25, child: Image.asset(name, color: paintGreen, width: 30,)),
            ),
            gph10,
            Text(data),
          ],
        ),
      ),
    );
  }
}
