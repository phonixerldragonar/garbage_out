import 'package:flutter/material.dart';


class TxtBtn extends StatelessWidget {
  const TxtBtn({
    super.key,
    required this.onPressed,
    required this.addText,
    this.trueSize = true,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.white,
    this.txtColor = Colors.black,
    this.withIcon = true,
    this.icon = Icons.login,
    this.iconColor = Colors.black,
    this.padding = const EdgeInsets.all(12),
  });

  final  void Function()? onPressed;
  final String addText;
  final bool trueSize;
  final Color? backgroundColor;
  final Color txtColor;
  final Color borderColor;
  final bool withIcon;
  final IconData icon;
  final Color iconColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: padding,
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: borderColor),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: trueSize ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(addText, style: TextStyle(color: txtColor)),
          if(withIcon)
            SizedBox(width: 10,),
          if(withIcon)
            Icon(icon, color: iconColor),
          // Image.asset('assets/icons/black-down.png', color: Colors.white,)
        ],
      ),
    );
  }
}