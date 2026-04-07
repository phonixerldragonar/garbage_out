import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:garbage_out/src/common_widgets/app_text_button.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';
import '../../../common_widgets/app_form_text_field.dart';
import '../../../common_widgets/txt_btn.dart';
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
        Text(
          'Mtm Momo Page',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: darkGreen,
          ),
        ),
        gph10,
        Image.asset("assets/images/MTN_logo.png", width: 200,),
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
    );
  }
}
