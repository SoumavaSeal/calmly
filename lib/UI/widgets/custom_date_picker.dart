import 'package:calmly/UI/themes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';

class CustomDatePicker extends StatefulWidget {
  final ValueChanged<DateTime> onSelect;

  const CustomDatePicker({super.key, required this.onSelect});

  @override
  State<StatefulWidget> createState() => _CustomDatePicker();
}

class _CustomDatePicker extends State<CustomDatePicker> {
  DateTime _selDate = DateTime.now();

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
              Text("Choose Date", style: Themes.sectionTitle),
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
          height: 216,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.date,
            onDateTimeChanged: (DateTime newDate) {
              _selDate = newDate;
            },
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onSelect(_selDate);
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Themes.deepBlue),
              child: Text(
                "Set the Date",
                style: Themes.button.copyWith(color: Themes.surfaceLight),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
