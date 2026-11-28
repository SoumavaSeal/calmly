import 'package:calmly/UI/pages/new_task.dart';
import 'package:calmly/UI/themes.dart';
import 'package:flutter/material.dart';

class PrioritiesBlank extends StatelessWidget {
  const PrioritiesBlank({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 80,
          width: 80,
          margin: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Themes.tint200,
          ),
          child: Icon(
            Icons.check_box_outlined,
            size: 32,
            color: Themes.deepBlue,
          ),
        ),

        const SizedBox(height: 15),

        Text(
          "Nothing Planned Yet",
          style: Themes.sectionTitle.copyWith(color: Themes.primaryTextLight),
        ),
        Text("Add your first task to start the day", style: Themes.body),

        const SizedBox(height: 15),

        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NewTask()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Themes.tint200,
            foregroundColor: Themes.deepBlue,
          ),
          child: Text("Add a Task", style: Themes.button),
        ),
      ],
    );
  }
}
