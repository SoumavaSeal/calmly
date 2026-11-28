import 'package:calmly/UI/pages/new_project.dart';
import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/custom_date_picker.dart';
import 'package:calmly/UI/widgets/custom_textfield.dart';
import 'package:calmly/data/models/project.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class NewTask extends StatefulWidget {
  const NewTask({super.key});

  @override
  State<StatefulWidget> createState() => _NewTaskState();
}

class _NewTaskState extends State<NewTask> {
  final TextEditingController _nameController = TextEditingController();
  int dueDateTabId = 0;
  int durationTabId = 0;
  int priority = 0;
  int selProjID = 1;
  TimeOfDay selTime = TimeOfDay.now();
  DateTime dueDate = DateTime.now();
  int duration = 0;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        title: Text("New Task", style: Themes.screenTitle),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextfield(
                label: "NAME",
                controller: _nameController,
                hint: "e.g. Draft Q1 roadmap outline",
              ),

              const SizedBox(height: 30),

              Text(
                "DUE",
                style: Themes.label.copyWith(color: Themes.secondaryTextLight),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _TabButton(
                    id: 0,
                    label: "Today",
                    onTap: () {
                      setState(() {
                        dueDate = DateTime.now();
                        dueDateTabId = 0;
                      });
                    },
                    isSelected: dueDateTabId == 0,
                  ),
                  _TabButton(
                    id: 1,
                    label: "Tomorrow",
                    onTap: () {
                      setState(() {
                        dueDate = DateTime.now().add(Duration(days: 1));
                        dueDateTabId = 1;
                      });
                    },
                    isSelected: dueDateTabId == 1,
                  ),
                  _TabButton(
                    id: 2,
                    label: (dueDateTabId == 2)
                        ? DateFormat("dd MMM").format(dueDate)
                        : "Pick Date",
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        showDragHandle: true,
                        builder: (context) {
                          return CustomDatePicker(
                            onSelect: (DateTime date) {
                              setState(() {
                                dueDate = date;
                                dueDateTabId = 2;
                              });
                            },
                          );
                        },
                      );
                    },
                    isSelected: dueDateTabId == 2,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                "DURATION",
                style: Themes.label.copyWith(color: Themes.secondaryTextLight),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _TabButton(
                    id: 0,
                    label: "15m",
                    isSelected: durationTabId == 0,
                    onTap: () {
                      setState(() {
                        duration = 15;
                        durationTabId = 0;
                      });
                    },
                  ),

                  _TabButton(
                    id: 1,
                    label: "30m",
                    isSelected: durationTabId == 1,
                    onTap: () {
                      setState(() {
                        duration = 30;
                        durationTabId = 1;
                      });
                    },
                  ),

                  _TabButton(
                    id: 2,
                    label: "45m",
                    isSelected: durationTabId == 2,
                    onTap: () {
                      setState(() {
                        duration = 45;
                        durationTabId = 2;
                      });
                    },
                  ),

                  _TabButton(
                    id: 3,
                    label: "Custom",
                    isSelected: durationTabId == 3,
                    onTap: () {
                      setState(() {
                        duration = 60;
                        durationTabId = 3;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                "PRIORITY",
                style: Themes.label.copyWith(color: Themes.secondaryTextLight),
              ),

              const SizedBox(height: 10),

              Container(
                height: 50,
                padding: EdgeInsets.all(5),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffE9EAE3),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _PriorityTab(
                      id: 0,
                      label: "Low",
                      isActive: (priority == 0),
                      onTap: () {
                        setState(() {
                          priority = 0;
                        });
                      },
                    ),

                    _PriorityTab(
                      id: 1,
                      label: "Medium",
                      isActive: (priority == 1),
                      onTap: () {
                        setState(() {
                          priority = 1;
                        });
                      },
                    ),

                    _PriorityTab(
                      id: 2,
                      label: "High",
                      isActive: (priority == 2),
                      onTap: () {
                        setState(() {
                          priority = 2;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Container(
                // height: 300,
                width: double.infinity,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Themes.surfaceLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _GroupItem(
                      icon: HeroIcon(HeroIcons.folder),
                      label: "Project",
                      action: Consumer<ProjectProvider>(
                        builder: (context, projProv, child) {
                          Project? proj = projProv.projects
                              .where((p) => p.id == selProjID)
                              .firstOrNull;
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 5,
                            children: [
                              Container(
                                height: 15,
                                width: 15,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color:
                                      Themes.pickColorsList[proj?.colorId ?? 0],
                                ),
                              ),

                              Text(proj?.name ?? "", style: Themes.itemTitle),

                              const Icon(
                                Icons.chevron_right_outlined,
                                color: Colors.grey,
                                size: 20,
                              ),
                            ],
                          );
                        },
                      ),
                      onTap: () {
                        showModalBottomSheet(
                          showDragHandle: true,
                          context: context,
                          backgroundColor: Themes.surfaceLight,
                          builder: (BuildContext context) {
                            return SizedBox(
                              height: 450,
                              child: Consumer<ProjectProvider>(
                                builder: (context, projProvider, child) {
                                  final projList = projProvider.projects;

                                  if (projProvider.isLoading) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }

                                  if (projProvider.error != null) {
                                    Center(
                                      child: Text(
                                        projProvider.error.toString(),
                                      ),
                                    );
                                  }

                                  if (projList.isEmpty) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20.0,
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Choose Project",
                                                style: Themes.sectionTitle,
                                              ),
                                              Text(
                                                "0 Projects",
                                                style: Themes.secondary,
                                              ),
                                            ],
                                          ),

                                          Expanded(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              spacing: 20,
                                              children: [
                                                Container(
                                                  height: 80,
                                                  width: 80,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Themes.tint100,
                                                  ),
                                                  child: Icon(
                                                    Icons.add,
                                                    size: 32,
                                                    color: Themes.deepBlue,
                                                  ),
                                                ),

                                                Text(
                                                  "Add new Project",
                                                  style: Themes.sectionTitle,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }

                                  return Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Choose Project",
                                              style: Themes.sectionTitle,
                                            ),
                                            Text(
                                              "${projList.length} Projects",
                                              style: Themes.secondary,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        color: Themes.backgroundLight,
                                        height: 300,
                                        child: ListView.separated(
                                          separatorBuilder: (context, index) {
                                            return const SizedBox(height: 5);
                                          },
                                          itemCount: projList.length,
                                          itemBuilder: (context, index) {
                                            Project proj = projList[index];

                                            return ListTile(
                                              onTap: () {
                                                setState(() {
                                                  selProjID = proj.id;
                                                });
                                                Navigator.of(context).pop();
                                              },
                                              leading: (proj.icon.isEmpty)
                                                  ? Container(
                                                      height: 15,
                                                      width: 15,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color:
                                                            Themes
                                                                .pickColorsList[proj
                                                                .colorId],
                                                      ),
                                                    )
                                                  : Text(proj.icon),
                                              title: Text(
                                                proj.name,
                                                style: Themes.itemTitle,
                                              ),
                                              trailing: Text(
                                                "2 Tasks",
                                                style: Themes.caption,
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      ListTile(
                                        onTap: () {
                                          Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const NewProject(),
                                            ),
                                          );
                                        },
                                        leading: Icon(Icons.add),
                                        title: Text(
                                          "New Project",
                                          style: Themes.itemTitle.copyWith(
                                            color: Themes.deepBlue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),

                    _GroupItem(
                      icon: HeroIcon(HeroIcons.clock),
                      label: "Time",
                      action: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 5,
                        children: [
                          Text(
                            selTime!.format(context),
                            style: Themes.itemTitle,
                          ),
                          Icon(
                            Icons.chevron_right_outlined,
                            color: Colors.grey,
                            size: 20,
                          ),
                        ],
                      ),
                      onTap: () {
                        showModalBottomSheet(
                          showDragHandle: true,
                          context: context,
                          builder: (context) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Set Time",
                                        style: Themes.sectionTitle,
                                      ),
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
                                      setState(() {
                                        selTime = TimeOfDay(
                                          hour: newDate.hour,
                                          minute: newDate.minute,
                                        );
                                      });
                                    },
                                    mode: CupertinoDatePickerMode.time,
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 20,
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Themes.deepBlue,
                                      ),
                                      child: Text(
                                        "Set Time",
                                        style: Themes.button.copyWith(
                                          color: Themes.surfaceLight,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // const SizedBox.expand()
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_nameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please add a title"),
                          behavior: SnackBarBehavior.floating,
                          // backgroundColor: Themes.deepBlue,
                        ),
                      );

                      return;
                    }

                    final Task temp = Task(
                      id: 0,
                      title: _nameController.text,
                      projectId: selProjID,
                      priority: priority,
                      dueDate: dueDate.millisecondsSinceEpoch,
                      time: selTime.hourOfPeriod * 60 + selTime.minute,
                      duration: duration,
                      isCompleted: false,
                    );

                    await context.read<TaskProvider>().addTask(temp);

                    if (context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Themes.deepBlue,
                  ),
                  child: Text(
                    "Save a Task",
                    style: Themes.button.copyWith(color: Themes.surfaceLight),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GroupItem extends StatelessWidget {
  final Widget icon;
  final String label;
  final Widget action;
  final VoidCallback onTap;

  const _GroupItem({
    // super.key,
    required this.icon,
    required this.label,
    required this.action,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: GestureDetector(
        onTap: onTap,
        child: ListTile(
          leading: icon,
          title: Text(label, style: Themes.itemTitle),
          trailing: action,
        ),
      ),
    );
  }
}

class _PriorityTab extends StatelessWidget {
  final int id;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _PriorityTab({
    // super.key,
    required this.id,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        fixedSize: Size(100, 35),
        backgroundColor: (isActive) ? Themes.surfaceLight : Colors.transparent,
        foregroundColor: (isActive)
            ? Themes.primaryTextLight
            : Color(0xff41514b),
      ),
      child: Text(label, style: Themes.button),
    );
  }
}

class _TabButton extends StatelessWidget {
  final int id;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({
    // super.key,
    required this.id,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: (isSelected) ? Themes.deepBlue : Themes.surfaceLight,
        foregroundColor: (isSelected)
            ? Themes.surfaceLight
            : Themes.primaryTextLight,
      ),
      child: Text(label, style: Themes.button),
    );
  }
}
