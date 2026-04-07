import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

Future<void> showAlertDialog(
  BuildContext context, {
  String title = 'Action Failed',
  String message = 'Please try again.',
  String assetIcon = 'assets/images/Alert triangle.png',
  String buttonText = 'OK',
  VoidCallback? onPressed,
}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    transitionDuration: const Duration(milliseconds: 250),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOut);

      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      );
    },
    pageBuilder: (context, animation, secondaryAnimation) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        icon: Image.asset(assetIcon, width: 60, height: 60),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        content: Text(message, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(backgroundColor: paintGreen),
            child: Text(
              buttonText,
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      );
    },
  );
}
