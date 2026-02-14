import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/location_indicator.dart';
import 'package:garbage_out/src/common_widgets/quick_access_container.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/home/data/datasource/quick_access_list.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final accessList = ref.read(quickAccessListItemProvider);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                softWrap: true,
                text: TextSpan(
                  style: TextStyle(color: paintGreen),
                  children: [
                    TextSpan(
                      text: 'Good Mourning, ',
                      style: const TextStyle(
                        fontSize: 24,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    TextSpan(
                      text: 'Jane.',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              gph20,
              Container(
                height: 200,
                width: double.infinity,
                padding: pdAll10,
                decoration: BoxDecoration(
                  color: mediumGrey,
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage('assets/images/Trash_img.png'),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => context.goNamed(RouteNames.rewards.name),
                        child: Container(
                          padding: pdAll10,
                          decoration: BoxDecoration(
                            color: lightGreen,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Reward',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: darkGreen,
                                    ),
                                  ),
                                  gpw10,
                                  Image.asset(
                                    'assets/images/fluent_reward.png',
                                  ),
                                ],
                              ),
                              gph10,
                              Text('Available points'),
                              gph10,
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '345',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 40,
                                      color: darkGreen,
                                    ),
                                  ),
                                  gpw10,
                                  Text('points'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    gpw20,
                    Expanded(
                      child: InkWell(
                        onTap: () => context.goNamed(RouteNames.myPickups.name),
                        child: Container(
                          padding: pdAll10,
                          decoration: BoxDecoration(
                            color: lightGreen,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Live Tracker',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: darkGreen,
                                ),
                              ),
                              gph10,
                              Text(
                                '#GO234',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: darkGreen,
                                ),
                              ),
                              gph10,
                              Image.asset('assets/images/ultimate_garbage.png'),
                              gph10,
                              RichText(
                                softWrap: true,
                                text: TextSpan(
                                  style: TextStyle(color: Colors.black),
                                  children: [
                                    TextSpan(
                                      text: 'Status: ',
                                      style: const TextStyle(color: darkGreen),
                                    ),
                                    TextSpan(text: 'In progress'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              gph20,
              Text(
                'Quick Access',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              gph10,
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: accessList.map((element) {
                    return QuickAccessContainer(
                      data: element.iconDescription,
                      name: element.iconImage,
                      onTap: () => context.goNamed(element.iconRoute),
                    );
                  }).toList(),
                ),
              ),
              gph20,
              gph20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Current Location',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Icon(Icons.map_outlined),
                ],
              ),
              Wrap(
                spacing: 20,
                children: [
                  LocationIndicator(data: 'Ablekuma,Accra'),
                  LocationIndicator(data: 'G W-XXXX-XXXX'),
                ],
              ),
              gph10,
              Container(
                height: 150,
                width: double.infinity,
                padding: pdAll10,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/map_location.png'),
                  ),
                  color: mediumGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'View map',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
