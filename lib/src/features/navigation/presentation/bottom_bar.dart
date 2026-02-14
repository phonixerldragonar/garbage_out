import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final void Function(int)? onTap;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      backgroundColor: Colors.white,
      unselectedItemColor: Colors.grey,
      selectedItemColor: paintGreen,
      items: [
        BottomNavigationBarItem(
          icon: Image.asset('assets/images/house.png'),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/images/delivery-truck.png'),
          label: 'Pickups',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/images/ultimate_garbage.png'),
          label: 'Bins',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/images/fluent_reward.png'),
          label: 'Rewards',
        ),
      ],
    );
  }
}
