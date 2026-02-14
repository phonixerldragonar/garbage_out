import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:garbage_out/src/constant/color_constant.dart';

class TimeAndDateField extends StatelessWidget {
  const TimeAndDateField({
    super.key,
    required this.name,
    required this.inputType,
    required this.icon,
    this.validator,
    this.controller,
    this.onChanged,
    this.leadColor = grayGreen,
    this.suffixIcon,
    this.hintText,
    this.borderColor = mediumGrey,
  });

  final String name;
  final InputType inputType;
  final IconData icon;
  final String? Function(DateTime?)? validator;
  final TextEditingController? controller;
  final void Function(DateTime?)? onChanged;
  final Color leadColor;
  final String? hintText;
  final Widget? suffixIcon;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return FormBuilderDateTimePicker(
      name: name,
      inputType: inputType,
      validator: validator,
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        fillColor: borderColor,
        filled: true,
        hintText: hintText,
        hintStyle: TextStyle(color: grayGreen),
        prefixIcon: Icon(icon, color: leadColor),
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
        suffixIcon: suffixIcon,
      ),
    );
  }
}
