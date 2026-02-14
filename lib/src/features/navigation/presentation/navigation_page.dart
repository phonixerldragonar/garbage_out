import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/rainbow_outline.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/features/navigation/presentation/bottom_bar.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class NavigationPage extends ConsumerStatefulWidget {
  const NavigationPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState createState() => _NavigationPageState();
}

class _NavigationPageState extends ConsumerState<NavigationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Image.asset('assets/images/Rectangle_1.png'),
        ),
        title: Text(
          'Garbage Out',
          style: TextStyle(color: paintGreen, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_active_outlined),
          ),
          gpw10,
          InkWell(
            borderRadius: BorderRadius.circular(80),
            radius: 80,
            onTap: () => context.goNamed(RouteNames.profile.name),
            child: RainbowOutline(
              child: CircleAvatar(radius: 18, backgroundColor: Colors.black),
            ),
          ),
          gpw10,
        ],
      ),
      backgroundColor: Colors.white,
      body: widget.navigationShell,
      bottomNavigationBar: BottomBar(
        currentIndex: widget.navigationShell.currentIndex,
        onTap: (index) => _onItemTapped(index),
      ),
    );
  }

  void _onItemTapped(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }
}
