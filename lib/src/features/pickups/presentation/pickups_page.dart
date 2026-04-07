import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/app_form_date_picker.dart';
import 'package:garbage_out/src/common_widgets/app_form_text_field.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../common_widgets/app_text_button.dart';
import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';

class PickupsPage extends ConsumerStatefulWidget {
  const PickupsPage({super.key});

  @override
  ConsumerState createState() => _PickupsPageState();
}

class _PickupsPageState extends ConsumerState<PickupsPage> {

  bool _generalSwitch = false;
  bool _plasticSwitch = false;
  bool _organicSwitch = false;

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
                child: Text(
                  'Request Pickup',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: darkGreen,
                  ),
                ),
              ),
              gph20,
              gph20,
              Text(
                'Waste Type',
                style: TextStyle(fontWeight: FontWeight.bold, color: darkGreen),
              ),
              gph10,
              Wrap(
                spacing: 20,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [SwitchBtn(
                      switchValue: _generalSwitch,
                      onChanged: (bool newValue) {
                        setState(() {
                          _generalSwitch = newValue;
                        });
                      },
                    ), gpw10, Text('General')],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [SwitchBtn(
                      switchValue: _plasticSwitch,
                      onChanged: (bool newValue) {
                        setState(() {
                          _plasticSwitch = newValue;
                        });
                      },
                    ), gpw10, Text('Plastic')],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [SwitchBtn(
                      switchValue: _organicSwitch,
                      onChanged: (bool newValue) {
                        setState(() {
                          _organicSwitch = newValue;
                        });
                      },
                    ), gpw10, Text('Organic')],
                  ),
                ],
              ),
              gph20,
              Text(
                'Date',
                style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
              ),
              gph10,
              AppFormDatePicker(
                name: "Date",
                hintText: "DD/MM/YYYY",
                prefixIcon: Icon(CupertinoIcons.calendar),
              ),
              gph20,
              Text('Plan', style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold)),
              gph10,
              AppFormTextField(
                name: "Plan",
                hintText: "Daily",
                prefixIcon: Icon(
                  CupertinoIcons.cube_box,
                ),
              ),
              gph20,
              Text(
                'Location',
                style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
              ),
              gph10,
              AppFormTextField(
                name: "Location",
                hintText: "GA-XXXX-XXXX",
                prefixIcon: Icon(
                  CupertinoIcons.map,
                ),
              ),
              gph20,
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
