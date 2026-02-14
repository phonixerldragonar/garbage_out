import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/pickups/presentation/my_pickup_list_container.dart';
import 'package:go_router/go_router.dart';

import '../../../constant/gap_constant.dart';
import '../../../routing/route_names.dart';

class MyPickupPage extends ConsumerStatefulWidget {
  const MyPickupPage({super.key});

  @override
  ConsumerState createState() => _MyPickupPageState();
}

class _MyPickupPageState extends ConsumerState<MyPickupPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.goNamed(RouteNames.home.name),
          icon: Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        title:  Text(
          'My Pickups',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: darkGreen,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.transparent,
        foregroundColor: paintGreen,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: Icon(Icons.add_circle_outline_outlined, size: 50),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            children: [

              MyPickupListContainer(),
            ],
          ),
        ),
      ),
    );
  }
}
