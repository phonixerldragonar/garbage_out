import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/terms_text.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

import '../../../common_widgets/app_form_drop_down_field.dart';
import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';

class RewardPage extends ConsumerStatefulWidget {
  const RewardPage({super.key});

  @override
  ConsumerState createState() => _RewardPageState();
}

class _RewardPageState extends ConsumerState<RewardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Reward',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: darkGreen,
                      ),
                    ),
                    gpw10,
                    Image.asset('assets/images/fluent_reward.png'),
                  ],
                ),
              ),
              gph20,
              Container(
                height: 200,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: mediumGrey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Available point'),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.more_vert),
                        ),
                      ],
                    ),
                    gph10,
                    RichText(
                      softWrap: true,
                      text: TextSpan(
                        style: TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: '274 ',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: darkGreen,
                              fontSize: 100,
                            ),
                          ),
                          TextSpan(text: 'points'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              gph20,
              Text(
                'Redeem Points',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text('Discount on your next pickup', style: TextStyle()),
              gph10,
              AppFormDropDownField(
                name: '',
                items: ['- Select offer -'],
                selectedStatus: '- Select offer -',
                applyUpperName: false,
                style: TextStyle(
                  color: grayGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              gph20,
              Text(
                'FAQs?',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: darkGreen,
                ),
              ),
              gph10,
              AppFormDropDownField(
                name: '',
                items: ['- Select offer -'],
                selectedStatus: '- Select offer -',
                applyUpperName: false,
                style: TextStyle(
                  color: grayGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              gph20,
              AppFormDropDownField(
                name: '',
                items: ['- Select offer -'],
                selectedStatus: '- Select offer -',
                applyUpperName: false,
                style: TextStyle(
                  color: grayGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              gph20,
              AppFormDropDownField(
                name: '',
                items: ['- Select offer -'],
                selectedStatus: '- Select offer -',
                applyUpperName: false,
                style: TextStyle(
                  color: grayGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              gph20,
              gph20,
              Text(
                'Terms and Conditions applied',
                style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
              ),
              TermsText(onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
