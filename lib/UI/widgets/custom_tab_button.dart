import 'package:calmly/UI/themes.dart';
import 'package:flutter/material.dart';

class CustomTabButton extends StatelessWidget {
  final String label;
  final VoidCallback onClick;
  final Color? bgColor;

  const CustomTabButton({
    super.key,
    required this.label,
    required this.onClick,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onClick,
      style: TextButton.styleFrom(
        backgroundColor: bgColor,
        textStyle: Themes.button,
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 5),
      ),
      child: Text(label),
    );
  }
}
