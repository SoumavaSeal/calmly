import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/task_list_container.dart';
import 'package:calmly/data/models/project.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<StatefulWidget> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  int curView = 0;
  int selProjId = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
      child: Consumer<TaskProvider>(
        builder: (context, taskProvider, child) {
          final List<Task> tasks = taskProvider.tasks;
          return Column(
            spacing: 20,
            children: [
              AppBar(
                titleSpacing: 0,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 5,
                  children: [
                    Text("Tasks", style: Themes.title),
                    Text(
                      "5 Left for Today",
                      style: Themes.secondary.copyWith(
                        color: Themes.secondaryTextLight,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(width: 0.5)),
                ),
                child: Row(
                  spacing: 20,
                  children: [
                    _Views(
                      label: "Today",
                      isSelected: (curView == 0),
                      onSelcted: () {
                        setState(() {
                          curView = 0;
                        });
                      },
                    ),
                    _Views(
                      label: "Upcoming",
                      isSelected: (curView == 1),
                      onSelcted: () {
                        setState(() {
                          curView = 1;
                        });
                      },
                    ),
                    _Views(
                      label: "Overdue",
                      isSelected: (curView == 2),
                      onSelcted: () {
                        setState(() {
                          curView = 2;
                        });
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 30,
                child: Consumer<ProjectProvider>(
                  builder: (context, projProvider, child) {
                    final List<Project> projList = projProvider.projects;

                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: projList.length + 1,

                      itemBuilder: (context, index) {
                        final int projID = (index == 0)
                            ? 0
                            : projList[index - 1].id;
                        final String projName = (index == 0)
                            ? "All"
                            : projList[index - 1].name;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selProjId = projID;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: Themes.outline,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              color: (projID == selProjId)
                                  ? Themes.deepBlue
                                  : Themes.surfaceLight,
                            ),
                            child: Center(
                              child: Text(
                                projName,
                                style: Themes.label.copyWith(
                                  color: (projID == selProjId)
                                      ? Themes.surfaceLight
                                      : Themes.primaryTextLight,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(width: 10);
                      },
                    );
                  },
                ),
              ),

              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Themes.surfaceLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: TaskListContainer(tasks: tasks),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Views extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelcted;

  const _Views({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onSelcted,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelcted,
      child: Container(
        height: 40,
        // padding: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          border: Border(
            bottom: (isSelected)
                ? BorderSide(color: Themes.deepBlue, width: 3)
                : BorderSide.none,
          ),
        ),
        child: Text(
          label,
          style: (isSelected)
              ? Themes.sectionTitle
              : Themes.sectionTitle.copyWith(
                  color: Themes.secondaryTextLight,
                  fontWeight: FontWeight.w100,
                ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
