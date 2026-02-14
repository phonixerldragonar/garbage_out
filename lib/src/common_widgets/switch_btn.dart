import 'package:flutter/cupertino.dart';

class SwitchBtn extends StatelessWidget {
  const SwitchBtn({super.key, this.switchValue = false, this.onChanged});

  final bool switchValue;
  final void Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return CupertinoSwitch(
      value: switchValue,
      onChanged: onChanged,
    );
  }
}

// class SwitchBtn extends StatefulWidget {
//   const SwitchBtn({super.key, this.switchValue = false});
//
//   final bool switchValue;
//
//   @override
//   State<SwitchBtn> createState() => _SwitchBtnState();
// }
//
// class _SwitchBtnState extends State<SwitchBtn> {
//   bool _switchValue = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return CupertinoSwitch(
//       value: _switchValue,
//       onChanged: (bool newValue) {
//         setState(() {
//           _switchValue = newValue;
//         });
//       },
//     );
//   }
// }