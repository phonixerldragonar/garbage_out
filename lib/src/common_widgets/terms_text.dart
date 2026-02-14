import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

class TermsTextTwo extends StatelessWidget {
  const TermsTextTwo({
    super.key,
    required this.onTap,
    this.color = Colors.white,
    this.termTxt = 'Already a member? ',
    this.termTxtOne = 'Log In',
    this.textAlign =TextAlign.start,
  });

  final VoidCallback onTap;
  final Color color;
  final String termTxt;
  final String termTxtOne;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      softWrap: true,
      text: TextSpan(
        style: TextStyle(color: color),
        children: [
          TextSpan(
            text: termTxt,
            style: const TextStyle(
              //color: secondary,
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
          TextSpan(
            text: termTxtOne,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: darkGreen
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
    );
  }
}


class TermsTextOne extends StatelessWidget {
  const TermsTextOne({
    super.key,
    required this.onTap,
    this.color = Colors.white,
    this.termTxt = 'Already a member? ',
    this.termTxtOne = 'Log In',
    this.textAlign =TextAlign.start,
  });

  final VoidCallback onTap;
  final Color color;
  final String termTxt;
  final String termTxtOne;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAlign,
      softWrap: true,
      text: TextSpan(
        style: TextStyle(color: color),
        children: [
          TextSpan(
            text: termTxt,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: darkGreen
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
          TextSpan(
            text: termTxtOne,
            style: const TextStyle(
            ),
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
    );
  }
}


class TermsText extends StatelessWidget {
  const TermsText({
    super.key,
    required this.onTap,
    this.color = paintGreen,
    this.termTxt = 'Read More',
    this.decoration,
  });

  final VoidCallback onTap;
  final Color color;
  final String termTxt;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      softWrap: true,
      text: TextSpan(
        style: TextStyle(color: color, decoration: decoration),
        children: [
          TextSpan(
            text: termTxt,
            recognizer: TapGestureRecognizer()..onTap = onTap,
          ),
        ],
      ),
    );
  }
}
