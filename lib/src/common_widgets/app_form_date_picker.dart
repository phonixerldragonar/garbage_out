import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../constant/color_constant.dart';

class AppFormDatePicker extends StatelessWidget {
  const AppFormDatePicker({
    super.key,
    required this.name,
    this.label,
    this.prefixIcon,
    this.validator,
    this.fillColor,
    this.helperText,
    this.hintText,
  });

  final String name;
  final String? label;
  final Widget? prefixIcon;
  final String? Function(DateTime?)? validator;
  final Color? fillColor;
  final String? hintText;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    return FormBuilderDateTimePicker(
      name: name,
      inputType: InputType.date,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon,
        hintText: hintText,
        helperText: helperText,
        filled: true,
        fillColor: fillColor ?? Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: paintGreen, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}