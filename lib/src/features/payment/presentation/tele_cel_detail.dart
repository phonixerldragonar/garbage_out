import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:garbage_out/src/common_widgets/app_form_text_field.dart';
import 'package:garbage_out/src/common_widgets/app_text_button.dart';

import '../../../common_widgets/txt_btn.dart';
import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';


class TeleCelDetail extends StatefulWidget {
  const TeleCelDetail({super.key});

  @override
  State<TeleCelDetail> createState() => _TeleCelDetailState();
}

class _TeleCelDetailState extends State<TeleCelDetail> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Tele Cel Cash Page', style: TextStyle(fontSize: 20),),
        gph10,
        Image.asset("assets/images/Telecel-Cash-logo.jpeg", width: 200,),
        gph20,
        AppFormTextField(
          name: "PhoneNumber",
          label: "Phone Number",
          prefixIcon: Icon(CupertinoIcons.phone),
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          validator: FormBuilderValidators.compose([
            FormBuilderValidators.required(
              errorText: 'Phone Number is required',
            ),
          ]),
        ),
        gph20,
        AppTextButton(text: "Confirm", onPressed: () {})
      ],
    );  }
}
