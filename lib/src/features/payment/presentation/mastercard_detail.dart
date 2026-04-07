import 'package:flutter/material.dart';
import 'package:garbage_out/src/common_widgets/app_text_button.dart';

import '../../../common_widgets/txt_btn.dart';
import '../../../constant/color_constant.dart';
import '../../../constant/gap_constant.dart';


class MastercardDetail extends StatefulWidget {
  const MastercardDetail({super.key});

  @override
  State<MastercardDetail> createState() => _MastercardDetailState();
}

class _MastercardDetailState extends State<MastercardDetail> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Mastercard Page', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkGreen),),
        gph10,
        Image.asset("assets/images/master_card_logo.png", width: 200,),
        gph20,
        AppTextButton(text: "Confirm", onPressed: () {})
      ],
    );  }
}
