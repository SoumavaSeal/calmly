import 'package:calmly/UI/themes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';

class CustomTimePicker extends StatelessWidget {
  final ValueChanged<DateTime> onSelect;

  const CustomTimePicker({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Set Time", style: Themes.sectionTitle),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: HeroIcon(HeroIcons.xMark),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: CupertinoDatePicker(
            onDateTimeChanged: (DateTime newDate) {
              {}
            },
            mode: CupertinoDatePickerMode.time,
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Themes.deepBlue),
              child: Text(
                "Set Time",
                style: Themes.button.copyWith(color: Themes.surfaceLight),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
