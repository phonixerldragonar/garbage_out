import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';

import '../../../common_widgets/txt_btn.dart';
import '../../../common_widgets/txt_form_field.dart';
import '../../../constant/color_constant.dart';

class MtmMomoDetail extends StatefulWidget {
  const MtmMomoDetail({super.key});

  @override
  State<MtmMomoDetail> createState() => _MtmMomoDetailState();
}

class _MtmMomoDetailState extends State<MtmMomoDetail> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(''),
        gph20,
        Text('Mtm Momo Page', style: TextStyle(fontSize: 20)),
        gph20,
        TxtFormField(
          //controller: _signupPhoneNumberController,
          labelTxt: const Text('Phone Number'),
          name: 'PhoneNumber',
          leadIcon: Icons.phone_outlined,

          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(
              errorText: 'Phone Number is required',
            ),
            FormBuilderValidators.phoneNumber(
              regex:
                  r'^(0)(20|23|24|25|26|27|28|50|54|55|56|57|59)\d{7}$'
                      as RegExp,
              errorText: 'Enter a valid phone number',
            ),
          ]),
        ),
        gph20,
        TxtBtn(
          onPressed: () {},
          addText: 'Confirm',
          backgroundColor: lightGrey,
          borderColor: lightGrey,
          txtColor: paintGreen,
          withIcon: false,
        ),
      ],
    );
  }
}
