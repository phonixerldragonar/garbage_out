import 'package:flutter/material.dart';
import 'package:garbage_out/src/common_widgets/horizontal_bar.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';


class HorizontalOrBar extends StatelessWidget {
  const HorizontalOrBar({super.key, this.middleTxt = 'Or'});

  final String middleTxt;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: HorizontalBar()),
        gpw20,
        Text(middleTxt),
        gpw20,
        Expanded(child: HorizontalBar()),
      ],
    );
  }
}



