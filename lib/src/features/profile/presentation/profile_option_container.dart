import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/padding_constant.dart';

class ProfileOptionContainer extends StatelessWidget {
  const ProfileOptionContainer({
    super.key,
    this.onTap,
    this.optionTxt = 'Setting',
    this.icon = Icons.arrow_forward_ios,
  });

  final void Function()? onTap;
  final String optionTxt;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: pdAll10,
          decoration: BoxDecoration(
            color: lightGrey,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(child: Row(children: [Text(optionTxt)])),
              IconButton(
                onPressed: () {},
                icon: Icon(icon, color: darkGreen),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
