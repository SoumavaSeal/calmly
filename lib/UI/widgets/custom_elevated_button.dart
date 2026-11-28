import 'package:calmly/UI/themes.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final String label;
  final VoidCallback action;

  const CustomElevatedButton({
    super.key,
    required this.label,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            action();
            Navigator.of(context).pop();
          },
          style: ElevatedButton.styleFrom(backgroundColor: Themes.deepBlue),
          child: Text(
            label,
            style: Themes.button.copyWith(color: Themes.surfaceLight),
          ),
        ),
      ),
    );
  }
}
