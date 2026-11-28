import 'package:calmly/UI/pages/new_task.dart';
import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/no_task_icon.dart';
import 'package:calmly/UI/widgets/quick_task_details.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TaskListContainer extends StatefulWidget {
  final List<Task> tasks;

  const TaskListContainer({super.key, required this.tasks});

  @override
  State<StatefulWidget> createState() => _TaskListContainer();
}

class _TaskListContainer extends State<TaskListContainer> {
  @override
  Widget build(BuildContext context) {
    final List<Task> lowPriorityTasks = widget.tasks
        .where((t) => t.priority == 0)
        .toList();

    final List<Task> mediumPriorityTasks = widget.tasks
        .where((t) => t.priority == 1)
        .toList();

    final List<Task> highPriorityTasks = widget.tasks
        .where((t) => t.priority == 2)
        .toList();

    if (widget.tasks.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NoTaskIcon(),
            const SizedBox(height: 20),
            Text("You're all caught up.", style: Themes.sectionTitle),
            Text(
              "Enjoy the quiet or add something new",
              style: Themes.body.copyWith(color: Themes.secondaryTextLight),
            ),
            const SizedBox(height: 20),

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
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (highPriorityTasks.isNotEmpty)
          Text(
            "HIGH PRIORITY",
            style: Themes.label.copyWith(color: Themes.secondaryTextLight),
          ),
        if (highPriorityTasks.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: highPriorityTasks.length,
              shrinkWrap: true,
              itemBuilder: (context, index) =>
                  _TaskItem(task: highPriorityTasks[index], onClick: () {}),
            ),
          ),

        if (mediumPriorityTasks.isNotEmpty)
          Text(
            "MEDIUM PRIORITY",
            style: Themes.label.copyWith(color: Themes.secondaryTextLight),
          ),
        if (mediumPriorityTasks.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: mediumPriorityTasks.length,
              shrinkWrap: true,
              itemBuilder: (context, index) =>
                  _TaskItem(task: mediumPriorityTasks[index], onClick: () {}),
            ),
          ),

        if (mediumPriorityTasks.isNotEmpty)
          Text(
            "LOW PRIORITY",
            style: Themes.label.copyWith(color: Themes.secondaryTextLight),
          ),
        if (mediumPriorityTasks.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: lowPriorityTasks.length,
              shrinkWrap: true,
              itemBuilder: (context, index) =>
                  _TaskItem(task: lowPriorityTasks[index], onClick: () {}),
              // physics: NeverScrollableScrollPhysics(),
            ),
          ),
      ],
    );
  }
}

class _TaskItem extends StatelessWidget {
  final Task task;
  final VoidCallback onClick;

  const _TaskItem({super.key, required this.task, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        showModalBottomSheet(
          showDragHandle: true,
          context: context,
          isDismissible: true,
          enableDrag: true,
          builder: (context) {
            return QuickTaskDetails(task: task);
          },
        );
      },
      contentPadding: EdgeInsets.zero,
      leading: Checkbox(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        value: task.isCompleted,
        onChanged: (check) {
          Task temp = task.copyWith(isCompleted: !task.isCompleted);
          context.read<TaskProvider>().updateTask(temp);
        },
      ),
      title: Text(
        task.title,
        style: Themes.itemTitle.copyWith(
          color: (task.isCompleted)
              ? Themes.secondaryTextLight
              : Themes.primaryTextLight,
          decoration: (task.isCompleted) ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text("Work"),
      trailing: Text(
        TimeOfDay(
          hour: task.time ~/ 60,
          minute: task.time % 60,
        ).format(context),
        style: Themes.time.copyWith(color: Themes.secondaryTextLight),
      ),
    );

    // ListTile(
    //   leading: Checkbox(value: false, onChanged: (check) {}),
    //   title: Text(task.title),
    // );
  }
}
