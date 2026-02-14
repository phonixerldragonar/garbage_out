import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

class OverlapContainer extends StatelessWidget {
  const OverlapContainer({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: darkGreen,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(50),
            spreadRadius: 2,
            blurRadius: 4,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: Container(
        width: double.infinity,
        padding: pdAll10,
        margin: EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white
        ),
        child: child,
      ),
    );
  }
}
