import 'package:calmly/UI/themes.dart';
import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;

  const CustomTextfield({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Themes.label.copyWith(color: Themes.secondaryTextLight),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          style: Themes.body,
          decoration: InputDecoration(
            filled: true,

            hintText: hint,
            hintStyle: Themes.body.copyWith(color: Themes.secondaryTextLight),

            fillColor: Themes.surfaceLight,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide(color: Themes.deepBlue, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide(color: Themes.deepBlue, width: 1),
            ),
          ),
        ),
      ],
    );
  }
}
