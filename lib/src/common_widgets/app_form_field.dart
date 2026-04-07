import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:intl/intl.dart';

import '../constant/color_constant.dart';

enum FieldType {
  text,
  password,
  dropdown,
  date,
}

class AppFormField extends StatelessWidget {
  const AppFormField({
    super.key,
    required this.name,
    this.label,
    this.hintText,
    this.controller,
    this.type = FieldType.text,
    this.items,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.helperText,
    this.fillColor,
  });

  final String name;
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final FieldType type;
  final List<String>? items;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? helperText;
  final Color? fillColor;
  final String? Function(dynamic)? validator;

  InputDecoration _decoration() {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      helperText: helperText,
      filled: true,
      fillColor: fillColor ?? Colors.grey.shade200,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case FieldType.text:
        return FormBuilderTextField(
          name: name,
          controller: controller,
          validator: validator,
          decoration: _decoration(),
        );

      case FieldType.password:
        return FormBuilderTextField(
          name: name,
          controller: controller,
          obscureText: true,
          validator: validator,
          decoration: _decoration(),
        );

      case FieldType.dropdown:
        return FormBuilderDropdown(
          name: name,
          validator: validator,
          items: items!
              .map((item) => DropdownMenuItem(
            value: item,
            child: Text(item),
          ))
              .toList(),
          decoration: _decoration(),
        );

      case FieldType.date:
        return FormBuilderDateTimePicker(
          name: name,
          inputType: InputType.date,
          format: DateFormat('dd MMM yyyy'),
          validator: validator,
          decoration: _decoration(),
        );
    }
  }
}