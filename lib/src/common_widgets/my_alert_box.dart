import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

Future<Future<Object?>> myAlertBox(
  BuildContext context, {
  String title = 'Reset Password Failed!',
  String alertTxt = 'Please try Again...',
  String alertSymbol = 'assets/logos/Alert triangle.png',
  required void Function() onPressed,
}) async {
  return showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    transitionDuration: const Duration(milliseconds: 200),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: CurvedAnimation(
          parent: animation,
          curve: Curves.easeOut,
        ).drive(Tween<Offset>(begin: const Offset(0, -1.0), end: Offset.zero)),
        child: child,
      );
    },
    pageBuilder: (context, animation, secondaryAnimation) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        backgroundColor: Colors.white,
        icon: Image.asset(
          alertSymbol,
          width: 60,
          height: 60,
        ), //const Icon(Icons.info_outline, size: 60, color: primary),
        title: Text(
          title,
          textAlign: TextAlign.center,
          softWrap: true,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        content: SizedBox(),
        actionsAlignment: MainAxisAlignment.center,
        actions: [],
      );
    },
  );
}
