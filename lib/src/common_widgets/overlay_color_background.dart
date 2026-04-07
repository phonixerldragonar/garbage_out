

import 'package:flutter/material.dart';

class OverlayColorBackground extends StatelessWidget {
  const OverlayColorBackground({super.key, this.color = Colors.black});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color.withAlpha(100)
      ),
    );
  }
}
