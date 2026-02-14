import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:garbage_out/src/constant/color_constant.dart';
import 'package:garbage_out/src/constant/gap_constant.dart';

class DropDownField extends StatefulWidget {
  const DropDownField({
    super.key,
    required this.name,
    required this.items,
    this.validator,
    this.prefixIcon,
    this.applyUpperName = true,
    this.style, required this.selectedStatus,
  });

  final String name;
  final List<String> items;
  final String? Function(dynamic)? validator;
  final Widget? prefixIcon;
  final TextStyle? style;
  final bool applyUpperName;
  final String selectedStatus;

  @override
  State<DropDownField> createState() => _DropDownFieldState();
}

class _DropDownFieldState extends State<DropDownField> {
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
          icon: Icon(Icons.keyboard_arrow_down_outlined),
          dropdownColor: Colors.white,
          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon,
            filled: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            fillColor: mediumGrey,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: mediumGrey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: mediumGrey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.green, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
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
