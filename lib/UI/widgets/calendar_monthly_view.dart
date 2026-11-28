import 'package:calmly/UI/themes.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/task.dart';

class CalendarMonthlyView extends StatefulWidget {
  final DateTime selDate;

  const CalendarMonthlyView({super.key, required this.selDate});

  @override
  State<StatefulWidget> createState() => _CalendarMonthlyViewState();
}

class _CalendarMonthlyViewState extends State<CalendarMonthlyView> {
  List<DateTime> _getDates(DateTime date) {
    DateTime firstDate = DateTime(date.year, date.month, 1);
    int weekDay = firstDate.weekday;
    DateTime start = firstDate.subtract(Duration(days: weekDay - 1));
    return List.generate(42, (index) => start.add(Duration(days: index)));
  }

  @override
  Widget build(BuildContext context) {
    final dates = _getDates(widget.selDate);

    return Expanded(
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = constraints.maxWidth / 7;
              return SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    String day = switch (index) {
                      0 => "M",
                      1 => "T",
                      2 => "W",
                      3 => "T",
                      4 => "F",
                      5 => "S",
                      6 => "S",
                      _ => "NA",
                    };
                    return SizedBox(
                      width: itemWidth,
                      child: Text(day, textAlign: TextAlign.center),
                    );
                  },
                ),
              );
            },
          ),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final itemHeight = constraints.maxHeight / 6;
                final itemWidth = constraints.maxWidth / 7;

                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: itemWidth / itemHeight,
                  ),
                  itemCount: 42,
                  itemBuilder: (context, index) {
                    final day = dates[index];
                    return Consumer<TaskProvider>(
                      builder: (context, taskProvider, child) {
                        final List<Task> curDayTasks = taskProvider.tasks
                            .where((t) {
                              DateTime taskDate =
                                  DateTime.fromMillisecondsSinceEpoch(
                                    t.dueDate,
                                  );
                              return DateUtils.isSameDay(taskDate, day);
                            })
                            .take(2)
                            .toList();

                        return SizedBox(
                          height: itemHeight,
                          width: itemWidth,
                          child: _MonthCell(
                            date: day,
                            tasks: curDayTasks,
                            isCurDay: DateUtils.isSameDay(day, DateTime.now()),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthCell extends StatelessWidget {
  final DateTime date;
  final List<Task> tasks;
  final bool isCurDay;

  const _MonthCell({
    super.key,
    required this.date,
    required this.tasks,
    required this.isCurDay,
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<Task>(
      onAcceptWithDetails: (details) {
        context.read<TaskProvider>().updateTask(
          details.data.copyWith(dueDate: date.millisecondsSinceEpoch),
        );
      },

      builder: (context, accecptedDate, rejectedDate) {
        return Container(
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: Themes.dividorLight),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCurDay ? Themes.deepBlue : Colors.transparent,
                ),
                child: Text(
                  date.day.toString(),
                  textAlign: TextAlign.center,
                  style: Themes.time.copyWith(
                    color: isCurDay
                        ? Themes.surfaceLight
                        : Themes.primaryTextLight,
                  ),
                ),
              ),

              Column(
                spacing: 2,
                children: tasks.map((t) {
                  return LongPressDraggable<Task>(
                    data: t,
                    feedback: Material(
                      color: Colors.red,
                      child: _TaskItems(task: t),
                    ),
                    child: _TaskItems(task: t),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TaskItems extends StatelessWidget {
  final Task task;

  const _TaskItems({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: task.isCompleted ? Themes.dividorLight : Themes.deepBlue,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        task.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Themes.caption.copyWith(color: Themes.surfaceLight),
      ),
    );
  }
}
