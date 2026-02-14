import 'package:flutter/material.dart';

class HorizontalBar extends StatelessWidget {
  const HorizontalBar({super.key, this.barMargin, this.height = 1});

  final EdgeInsetsGeometry? barMargin;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: barMargin,
      height: height, // Thickness of the bar
      width: double.infinity, // Full width
      color: Colors.black, // Color of the bar
    );
  }
}
