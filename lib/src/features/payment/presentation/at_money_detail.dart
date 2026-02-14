import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';

import '../../../common_widgets/txt_btn.dart';
import '../../../constant/color_constant.dart';


class AtMoneyDetail extends StatefulWidget {
  const AtMoneyDetail({super.key});

  @override
  State<AtMoneyDetail> createState() => _AtMoneyDetailState();
}

class _AtMoneyDetailState extends State<AtMoneyDetail> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text('At Money Detail', style: TextStyle(fontSize: 20),),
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
