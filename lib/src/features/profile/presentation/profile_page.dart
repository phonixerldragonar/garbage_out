import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/horizontal_bar.dart';
import 'package:garbage_out/src/common_widgets/overlap_container.dart';
import 'package:garbage_out/src/common_widgets/rainbow_outline.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/profile/presentation/profile_option_container.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.goNamed(RouteNames.pickups.name),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        title: Row(
          children: [
            Image.asset('assets/images/Rectangle_1.png', width: 40,),
            gpw10,
            Text(
              'Garbage Out',
              style: TextStyle(color: paintGreen, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OverlapContainer(
                child: Row(
                  children: [
                    RainbowOutline(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: lightGrey,
                      ),
                    ),
                    gpw10,
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Josella Jay',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: darkGreen,
                            ),
                          ),
                          gph10,
                          Text(
                            '(GW-8686-6867), Rockville street, Ablekuma-Accra',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    gpw10,
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.edit_outlined),
                    ),
                  ],
                ),
              ),
              gph20,
              gph10,
              Text('User Setting', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
              gph10,
              SimpleBar(),
              gph10,
              ProfileOptionContainer(optionTxt: 'Address & Personal Info',),
              ProfileOptionContainer(optionTxt: 'Payment Method',),
              gph10,
              Text('System Setting', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
              gph10,
              SimpleBar(),
              gph10,
              ProfileOptionContainer(optionTxt: 'Privacy & Security',),
              ProfileOptionContainer(optionTxt: 'Notification & Themes',),
              gph10,
              Text('Support', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
              gph10,
              SimpleBar(),
              gph10,
              ProfileOptionContainer(optionTxt: "Help Desk & FAQs",),
              ProfileOptionContainer(optionTxt: 'Terms & Conditions',),
              ProfileOptionContainer(optionTxt: 'Logout', icon: Icons.logout, onTap: () =>context.pop(),)

            ],
          ),
        ),
      ),
    );
  }
}


class SimpleBar extends StatelessWidget {
  const SimpleBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: HorizontalBar())
    ],);
  }
}

