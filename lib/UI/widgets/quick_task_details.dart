import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/custom_elevated_button.dart';
import 'package:calmly/UI/widgets/custom_project_picker.dart';
import 'package:calmly/data/models/project.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class QuickTaskDetails extends StatefulWidget {
  final Task? task;

  const QuickTaskDetails({super.key, this.task});

  @override
  State<StatefulWidget> createState() => QuickTaskDetailsState();
}

class QuickTaskDetailsState extends State<QuickTaskDetails> {
  final TextEditingController _nameController = TextEditingController();

  int? selProj;
  int? selectedPriority;
  late DateTime selDate;
  late int selTime;

  int curDatePickerMode = 0; // 0 - Date and 1 - Time

  String getPriority(int? priority) {
    switch (priority) {
      case 0:
        return "Low";
      case 1:
        return "Medium";
      case 2:
        return "High";
      default:
        return "Pick the Priority";
    }
  }

  String getDatetime(int dateInMS, int timeInMin) {
    String date = DateFormat(
      "MMM d",
    ).format(DateTime.fromMillisecondsSinceEpoch(dateInMS));
    String time = TimeOfDay(
      hour: timeInMin ~/ 60,
      minute: timeInMin % 60,
    ).format(context);

    return "$date, $time";
  }

  @override
  void initState() {
    _nameController.text = widget.task?.title ?? "";
    selProj = widget.task?.projectId;
    selectedPriority = widget.task?.priority;
    selDate = (widget.task != null)
        ? DateTime.fromMillisecondsSinceEpoch(widget.task!.dueDate)
        : DateTime.now();
    selTime =
        widget.task?.time ?? DateTime.now().hour * 60 + DateTime.now().minute;
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            TextField(
              controller: _nameController,
              style: Themes.title,

              decoration: InputDecoration(
                filled: true,

                hintText: "What would you like to do ?",
                hintStyle: Themes.itemTitle.copyWith(
                  color: Themes.secondaryTextLight,
                ),

                fillColor: Themes.surfaceLight,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),

            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,

                children: [
                  _LabelTab(
                    label: getDatetime(selDate.millisecondsSinceEpoch, selTime),
                    icon: HeroIcons.calendar,
                    onClick: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return DateTimePicker(
                            dateTime: selDate.copyWith(
                              hour: selTime ~/ 60,
                              minute: selTime % 60,
                            ),
                            onSelct: (date) {
                              setState(() {
                                selDate = date;
                                selTime = date.hour * 60 + date.minute;
                              });
                            },
                          );
                        },
                      );
                    },
                  ),

                  PopupMenuButton<int>(
                    padding: EdgeInsets.zero,
                    initialValue: selectedPriority,
                    color: Themes.surfaceLight,
                    onSelected: (value) {
                      setState(() {
                        selectedPriority = value;
                      });
                    },
                    itemBuilder: (context) => const <PopupMenuEntry<int>>[
                      PopupMenuItem<int>(value: 2, child: Text('High')),
                      PopupMenuItem<int>(value: 1, child: Text('Medium')),
                      PopupMenuItem<int>(value: 0, child: Text('Low')),
                    ],
                    child: _LabelTab(
                      label: getPriority(selectedPriority),
                      icon: HeroIcons.exclamationCircle,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10,
              ),
              child: GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return CustomProjectPicker(
                        onSelect: (projID) {
                          setState(() {
                            selProj = projID;
                          });
                        },
                      );
                    },
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Consumer<ProjectProvider>(
                      builder: (context, projProv, child) {
                        final List<Project> projList = projProv.projects;

                        final Project? curProj = projList
                            .where((p) => p.id == selProj)
                            .firstOrNull;

                        return Row(
                          spacing: 10,
                          children: [
                            Text(
                              curProj?.name ?? 'Inbox',
                              style: Themes.itemTitle,
                            ),

                            HeroIcon(HeroIcons.chevronUpDown),
                          ],
                        );
                      },
                    ),

                    IconButton(
                      onPressed: () async {
                        final TaskProvider taskProv = context
                            .read<TaskProvider>();
                        final int dueDate = DateTime(
                          selDate.year,
                          selDate.month,
                          selDate.day,
                        ).millisecondsSinceEpoch;

                        if (widget.task != null) {
                          await taskProv.updateTask(
                            widget.task!.copyWith(
                              title: _nameController.text,
                              projectId: selProj ?? widget.task!.projectId,
                              priority:
                                  selectedPriority ?? widget.task!.priority,
                              dueDate: dueDate,
                              time: selTime,
                            ),
                          );
                        } else {
                          await taskProv.addTask(
                            Task(
                              id: 0,
                              title: _nameController.text,
                              projectId: selProj ?? 1,
                              priority: selectedPriority ?? 0,
                              dueDate: dueDate,
                              time: selTime,
                              duration: 0,
                              isCompleted: false,
                            ),
                          );
                        }

                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: HeroIcon(
                        HeroIcons.arrowUpCircle,
                        style: HeroIconStyle.solid,
                        size: 52,
                        color: Themes.deepBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LabelTab extends StatelessWidget {
  final String label;
  final HeroIcons icon;
  final VoidCallback? onClick;

  const _LabelTab({
    super.key,
    required this.label,
    required this.icon,
    this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    final chip = Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Themes.tint100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        spacing: 5,
        children: [
          HeroIcon(icon, color: Themes.deepBlue, size: 18),

          Text(label, style: Themes.time.copyWith(color: Themes.deepBlue)),
        ],
      ),
    );

    if (onClick == null) return chip;

    return GestureDetector(onTap: onClick, child: chip);
  }
}

class DateTimePicker extends StatefulWidget {
  final DateTime dateTime;
  final ValueChanged<DateTime> onSelct;

  const DateTimePicker({
    super.key,
    required this.dateTime,
    required this.onSelct,
  });

  @override
  State<StatefulWidget> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  int curDatePickerMode = 0;

  late DateTime selDate;

  @override
  void initState() {
    selDate = widget.dateTime;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // The bottom sheet is height-constrained, so keep the confirm button
    // reachable by letting the picker content scroll.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          margin: const EdgeInsets.only(top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: _LabelTab(
                  label: DateFormat("MMM d, yyyy").format(selDate),
                  icon: HeroIcons.calendar,
                  onClick: () {
                    setState(() {
                      curDatePickerMode = 0;
                    });
                  },
                ),
              ),

              Expanded(
                child: _LabelTab(
                  label: DateFormat("hh:mm a").format(selDate),
                  icon: HeroIcons.calendar,
                  onClick: () {
                    setState(() {
                      curDatePickerMode = 1;
                    });
                  },
                ),
              ),
            ],
          ),
        ),

        (curDatePickerMode == 0)
            ? SizedBox(
                height: 320,
                child: CalendarDatePicker(
                  initialDate: selDate,
                  firstDate: DateTime(2013),
                  lastDate: DateTime(2028),
                  onDateChanged: (date) {
                    setState(() {
                      selDate = DateTime(
                        date.year,
                        date.month,
                        date.day,
                        selDate.hour,
                        selDate.minute,
                      );
                    });
                  },
                ),
              )
            : SizedBox(
                height: 320,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: selDate,
                  onDateTimeChanged: (DateTime newDateTime) {
                    setState(() {
                      selDate = selDate.copyWith(
                        hour: newDateTime.hour,
                        minute: newDateTime.minute,
                      );
                    });
                  },
                ),
              ),

        CustomElevatedButton(
          label: "Set Date and Time",
          action: () {
            widget.onSelct(selDate);
          },
        ),
      ],
    );
  }
}
