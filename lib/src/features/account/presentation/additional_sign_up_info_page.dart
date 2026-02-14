import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:garbage_out/src/common_widgets/switch_btn.dart';
import 'package:garbage_out/src/common_widgets/terms_text.dart';
import 'package:garbage_out/src/common_widgets/txt_btn.dart';
import 'package:garbage_out/src/common_widgets/txt_form_field.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';
import 'package:garbage_out/src/routing/route_names.dart';
import 'package:go_router/go_router.dart';

import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';

class AdditionalSignUpInfoPage extends ConsumerStatefulWidget {
  const AdditionalSignUpInfoPage({super.key});

  @override
  ConsumerState createState() => _AdditionalSignUpInfoPageState();
}

class _AdditionalSignUpInfoPageState
    extends ConsumerState<AdditionalSignUpInfoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: pdAll20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              gph20,
              Center(
                child: Text(
                  'Garbage Out',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: paintGreen,
                  ),
                ),
              ),
              gph10,
              Center(
                child: Image.asset('assets/images/Rectangle_1.png', width: 150),
              ),
              gph10,
              Center(
                child: Text(
                  'We just need a few info ...',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: paintGreen,
                  ),
                ),
              ),
              gph20,
              Text(
                'Select A Role',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: paintGreen,
                ),
              ),
              gph10,
              Row(children: [SwitchBtn(), gpw10, Text('Household')]),
              gph10,
              Row(children: [SwitchBtn(), gpw10, Text('Business')]),
              gph20,
              Text(
                'Please Enter your Digital Address',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: paintGreen,
                ),
              ),
              gph10,
              TxtFormField(
                hintText: 'G W-XXXX-XXXX',
                name: 'Location',
                leadIcon: Icons.location_on_outlined,
                suffixIcon: Icon(Icons.map_outlined, color: grayGreen), labelTxt: null,
              ),
              gph10,
              TermsTextOne(
                onTap: () {},
                termTxt: 'NB: ',
                termTxtOne: 'Click on the map icon to choose a location.',
                color: paintGreen,
              ),
              gph20,
              TxtBtn(
                onPressed: () => context.goNamed(RouteNames.home.name),
                addText: 'Submit',
                backgroundColor: lightGrey,
                borderColor: lightGrey,
                txtColor: paintGreen,
                withIcon: false,
              ),
              gph10,
            ],
          ),
        ),
      ),
    );
  }
}
