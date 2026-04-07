import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';

class AppFormDropDownField extends StatefulWidget {
  const AppFormDropDownField({
    super.key,
    required this.name,
    required this.items,
    this.validator,
    this.prefixIcon,
    this.applyUpperName = true,
    this.style, required this.selectedStatus,
    this.onChanged,
    this.fillColor,
    this.hintText,
    this.helperText
  });

  final String name;
  final List<String> items;
  final String? Function(dynamic)? validator;
  final Widget? prefixIcon;
  final TextStyle? style;
  final bool applyUpperName;
  final String selectedStatus;
  final ValueChanged<String>? onChanged;
  final Color? fillColor;
  final String? hintText;
  final String? helperText;


  @override
  State<AppFormDropDownField> createState() => _DropDownFieldState();
}

class _DropDownFieldState extends State<AppFormDropDownField> {
  late String selectedItem;

  @override
  void initState() {
    super.initState();
    selectedItem = widget.selectedStatus;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.applyUpperName) Text(widget.name),
        if (widget.applyUpperName) gph10,
        FormBuilderDropdown(
          name: widget.name,
          initialValue: selectedItem,
          borderRadius: BorderRadius.circular(8),
          style: widget.style,
          icon: Icon(CupertinoIcons.chevron_down),
          dropdownColor: Colors.white,
          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon,
            hintText: widget.hintText,
            helperText: widget.helperText,
            filled: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            fillColor: widget.fillColor ?? Colors.grey.shade200,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: paintGreen, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
            hoverColor: Colors.white54,
          ),
          validator: widget.validator,
          onChanged: (val) {
            if (val != null) {
              setState(() {
                selectedItem = val;
              });

              if (widget.onChanged != null) {
                widget.onChanged!(val);   // 👈 notify parent
              }
            }
          },
          items:
          widget.items.map((category) {
            return DropdownMenuItem(
              value: category,
              child: _categoryItemList(
                category: category,
                isSelected: selectedItem == category,
              ),
            );
          }).toList(),
          selectedItemBuilder: (context) {
            return widget.items.map((category) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  category,
                  //style: widget.style,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList();
          },
        ),
      ],
    );
  }

  Widget _categoryItemList({
    required String category,
    required bool isSelected,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? lightGreen : null,
        borderRadius: BorderRadius.circular(5),
      ),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              category,
              style: TextStyle(color: isSelected ? darkGreen : Colors.black),
            ),
          ),
          if (isSelected) Icon(Icons.check, color: darkGreen,),
        ],
      ),
    );
  }
}
