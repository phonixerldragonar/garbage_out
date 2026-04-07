import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

class OverlapContainer extends StatelessWidget {
  const OverlapContainer({super.key, this.child, this.innerColor = Colors.white, this.outerColor = darkGreen, this.width});

  final Widget? child;
  final Color innerColor;
  final Color outerColor;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: outerColor,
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
        width: width,
        padding: pdAll10,
        margin: EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: innerColor
        ),
        child: child,
      ),
    );
  }
}
