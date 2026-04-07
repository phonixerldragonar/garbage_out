import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

// class SwitchBtn extends StatelessWidget {
//   const SwitchBtn({super.key, this.switchValue = false, this.onChanged});
//
//   final bool switchValue;
//   final void Function(bool)? onChanged;
//
//   @override
//   Widget build(BuildContext context) {
//     return CupertinoSwitch(
//       value: switchValue,
//       onChanged: onChanged,
//     );
//   }
// }



class SwitchBtn extends StatelessWidget {
  const SwitchBtn({
    super.key,
    this.switchValue = false,
    this.onChanged,
  });

  final bool switchValue;
  final void Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: switchValue,
      onChanged: onChanged,
      activeTrackColor: paintGreen,

      thumbIcon: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const Icon(Icons.check, size: 14);
        }
        return const Icon(Icons.close, size: 14);
      }),
    );
  }
}
