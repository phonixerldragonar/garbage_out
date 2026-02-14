import 'package:flutter/material.dart';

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
        Text('Mastercard Page', style: TextStyle(fontSize: 20),),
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
    );  }
}
