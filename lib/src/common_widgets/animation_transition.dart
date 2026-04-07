import 'package:flutter/material.dart';

class AnimationTransition extends StatelessWidget {
  const AnimationTransition({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: SizeTransition(
            sizeFactor: animation,
            axisAlignment: -1, // grows from top
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
