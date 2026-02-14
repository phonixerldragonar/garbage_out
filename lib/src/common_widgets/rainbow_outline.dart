import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

class RainbowOutline extends StatelessWidget {
  const RainbowOutline({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3), // space for the border
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: darkGreen
        // gradient: const SweepGradient(
        //   colors: [
        //     white26
        //     // secondary,
        //     // tertiary,
        //     // blue,
        //     // orangeRed,
        //     // brandYellow,
        //     // Colors.red,
        //     // Colors.orange,
        //     // Colors.yellow,
        //     // Colors.green,
        //     // Colors.blue,
        //     // Colors.indigo,
        //     // Colors.purple,
        //     // Colors.red, // to complete the circle
        //   ],
        //   startAngle: 0.0,
        //   endAngle: 6.28319, // 2 * pi radians
        // ),
      ),
      child: child,
    );
  }
}
