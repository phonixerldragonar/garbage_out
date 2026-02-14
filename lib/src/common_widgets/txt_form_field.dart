import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

class TxtFormField extends StatelessWidget {
  const TxtFormField({
    super.key,
    this.controller,
    this.initialValue,
    this.labelTxt,
    required this.name,
    this.validator,
    this.leadIcon,
    this.suffixIcon,
    this.obscure = false,
    this.autofocus = false,
    this.hintText,
    this.readOnly = false,
    this.leadColor = grayGreen,
    this.isForget = true,
    this.onForget,
    this.onChanged,
    this.inputFormatters,
    this.borderColor = mediumGrey,
    this.isError = true,
    this.textInputAction,
    this.keyboardType,
    this.fillColor = mediumGrey,
    this.aboveTxtColor = Colors.black,
    this.maxLines = 1,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final Widget? labelTxt;
  final String? Function(String?)? validator;
  final IconData? leadIcon;
  final Widget? suffixIcon;
  final bool obscure;
  final bool autofocus;
  final String? hintText;
  final bool readOnly;
  final String name;
  final Color leadColor;
  final bool isForget;
  final void Function()? onForget;
  final void Function(String?)? onChanged;
  final Color borderColor;
  final bool isError;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final Color fillColor;
  final List<TextInputFormatter>? inputFormatters;
  final Color aboveTxtColor;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      controller: controller,
      initialValue: initialValue,
      name: name,
      readOnly: readOnly,
      validator: validator,
      onChanged: onChanged,
      obscureText: obscure,
      autofocus: autofocus,
      maxLines: maxLines,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        label: labelTxt,
        labelStyle: TextStyle(
          color: grayGreen
        ),
        filled: true,
        fillColor: fillColor,
        hintText: hintText,
        hintStyle: TextStyle(color: grayGreen),
        prefixIcon: Icon(leadIcon, color: leadColor),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: borderColor),
        ),
        floatingLabelStyle: TextStyle(color: Colors.black),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.green, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
        hoverColor: Colors.white54,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
