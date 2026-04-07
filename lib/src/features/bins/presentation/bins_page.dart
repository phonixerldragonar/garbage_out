import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/app_text_button.dart';
import 'package:garbage_out/src/common_widgets/image_slide.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/txt_btn.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/features/bins/data/bin_slide_list.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';

class BinsPage extends ConsumerStatefulWidget {
  const BinsPage({super.key});

  @override
  ConsumerState createState() => _BinsPageState();
}

class _BinsPageState extends ConsumerState<BinsPage> {
  bool _smallSwitch = false;
  bool _midSwitch = false;
  bool _largeSwitch = false;

  @override
  Widget build(BuildContext context) {
    final binList = ref.read(binSlideListItemProvider);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              gph20,
              Center(
                child: Text(
                  'Bins',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ),
              gph20,
              ImageSlide(slideProvider: binList),
              gph20,
              Text(
                'Select A Bin Type',
                style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen),
              ),
              gph10,
              Row(
                children: [
                  SwitchBtn(
                    switchValue: _smallSwitch,
                    onChanged: (bool newValue) {
                      setState(() {
                        _smallSwitch = newValue;
                      });
                    },
                  ),
                  gpw10,
                  Text('Small'),
                ],
              ),
              gph10,
              Row(
                children: [
                  SwitchBtn(
                    switchValue: _midSwitch,
                    onChanged: (bool newValue) {
                      setState(() {
                        _midSwitch = newValue;
                      });
                    },
                  ),
                  gpw10,
                  Text('Medium'),
                ],
              ),
              gph10,
              Row(
                children: [
                  SwitchBtn(
                    switchValue: _largeSwitch,
                    onChanged: (bool newValue) {
                      setState(() {
                        _largeSwitch = newValue;
                      });
                    },
                  ),
                  gpw10,
                  Text('Large'),
                ],
              ),
              gph20,
              gph20,
              AppTextButton(
                text: "Confirm",
                onPressed: () => context.goNamed(RouteNames.payment.name),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
