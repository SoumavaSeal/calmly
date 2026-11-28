import 'package:calmly/UI/themes.dart';
import 'package:flutter/material.dart';

class NoTaskIcon extends StatelessWidget {
  const NoTaskIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 80,
      margin: EdgeInsets.only(top: 20),
      decoration: BoxDecoration(shape: BoxShape.circle, color: Themes.tint200),
      child: Icon(Icons.check_box_outlined, size: 32, color: Themes.deepBlue),
    );
  }
}
