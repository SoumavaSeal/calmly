import 'dart:math' as Math;

import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/priorities_blank.dart';
import 'package:calmly/UI/widgets/quick_task_details.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text(
                    "Good morning, User",
                    style: Themes.secondary.copyWith(
                      color: Themes.secondaryTextLight,
                    ),
                  ),
                  Text(
                    DateFormat('EEEE, MMM dd').format(DateTime.now()),
                    style: Themes.title,
                  ),
                ],
              ),

              Container(
                height: 40,
                width: 40,
                margin: EdgeInsetsGeometry.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Themes.tint200,
                ),
                child: Center(
                  child: Text(
                    "U",
                    style: Themes.heading.copyWith(color: Themes.deepBlue),
                  ),
                ),
              ),
            ],
          ),

          SingleChildScrollView(
            child: Consumer<TaskProvider>(
              builder: (context, taskProvider, child) {
                List<Task> tasks = taskProvider.tasks.where((t) {
                  return DateUtils.isSameDay(
                    DateTime.now(),
                    DateTime.fromMillisecondsSinceEpoch(t.dueDate),
                  );
                }).toList();

                return Column(
                  children: [
                    // Priorities Section
                    Container(
                      height: 280,
                      margin: EdgeInsets.only(top: 20),
                      width: double.infinity,
                      padding: EdgeInsetsGeometry.all(20),
                      decoration: BoxDecoration(
                        color: Themes.surfaceLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Priorities for today",
                                style: Themes.sectionTitle.copyWith(
                                  color: Themes.primaryTextLight,
                                ),
                              ),
                              Text(
                                "${tasks.length} to do",
                                style: Themes.caption,
                              ),
                            ],
                          ),

                          (tasks.isEmpty)
                              ? PrioritiesBlank()
                              : Expanded(
                                  child: ListView.separated(
                                    itemCount: tasks.length,
                                    // itemCount: 3,
                                    itemBuilder: (context, index) {
                                      return ListTile(
                                        onTap: () {
                                          showModalBottomSheet(
                                            showDragHandle: true,
                                            context: context,
                                            isDismissible: true,
                                            enableDrag: true,
                                            builder: (context) {
                                              return QuickTaskDetails(
                                                task: tasks[index],
                                              );
                                            },
                                          );
                                        },
                                        contentPadding: EdgeInsets.zero,
                                        leading: Checkbox(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              5,
                                            ),
                                          ),
                                          value: tasks[index].isCompleted,
                                          onChanged: (check) {
                                            Task temp = tasks[index].copyWith(
                                              isCompleted:
                                                  !tasks[index].isCompleted,
                                            );
                                            context
                                                .read<TaskProvider>()
                                                .updateTask(temp);
                                          },
                                        ),
                                        title: Text(
                                          tasks[index].title,
                                          style: Themes.itemTitle.copyWith(
                                            color: (tasks[index].isCompleted)
                                                ? Themes.secondaryTextLight
                                                : Themes.primaryTextLight,
                                            decoration:
                                                (tasks[index].isCompleted)
                                                ? TextDecoration.lineThrough
                                                : null,
                                          ),
                                        ),
                                        trailing: Text(
                                          TimeOfDay(
                                            hour: tasks[index].time ~/ 60,
                                            minute: tasks[index].time % 60,
                                          ).format(context),
                                          style: Themes.time.copyWith(
                                            color: Themes.secondaryTextLight,
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return Divider(
                                        // thickness: 0.2,
                                        height: 0.5,
                                        color: Themes.dividorLight,
                                      );
                                    },
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
