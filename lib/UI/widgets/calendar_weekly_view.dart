import 'package:calmly/UI/themes.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CalendarWeeklyView extends StatefulWidget {
  final DateTime selDate;

  const CalendarWeeklyView({super.key, required this.selDate});

  @override
  State<StatefulWidget> createState() => _CalendarWeeklyViewState();
}

class _CalendarWeeklyViewState extends State<CalendarWeeklyView> {
  final pixelPerMinute = 1.0;

  List<DateTime> generateWeekDays(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    DateTime firstDay = normalized.subtract(Duration(days: date.weekday - 1));

    return List.generate(7, (index) {
      return DateTime(firstDay.year, firstDay.month, firstDay.day + index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final weekDates = generateWeekDays(widget.selDate);
    final double leftPadding = 40;

    return Expanded(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: leftPadding),
            child: SizedBox(
              height: 50,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth = constraints.maxWidth / 7;

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 7,
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: itemWidth,
                        child: Column(
                          spacing: 5,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat("EEEEE").format(weekDates[index]),
                              style: Themes.caption,
                            ),

                            (DateUtils.isSameDay(
                                  DateTime.now(),
                                  weekDates[index],
                                ))
                                ? Container(
                                    padding: EdgeInsetsGeometry.all(5),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Themes.deepBlue,
                                    ),
                                    child: Text(
                                      weekDates[index].day.toString(),
                                      style: Themes.time.copyWith(
                                        color: Themes.surfaceLight,
                                      ),
                                    ),
                                  )
                                : Text(
                                    weekDates[index].day.toString(),
                                    style: Themes.time,
                                  ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double dayWidth = (constraints.maxWidth - leftPadding) / 7;
                  double totalHeight = 24 * 60 * pixelPerMinute;
                  return SizedBox(
                    height: totalHeight,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _generateLabels(),
                        ...List.generate(7, (index) {
                          return SizedBox(
                            width: dayWidth,
                            child: _dayColumn(weekDates[index], dayWidth),
                          );
                        }),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _generateLabels() {
    double slotInterval = 30;

    return Column(
      children: List.generate(48, (index) {
        return Container(
          height: slotInterval * pixelPerMinute,
          width: 40,
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: index % 2 == 0
                    ? Colors.grey.shade400
                    : Colors.grey.shade200,
              ),
            ),
          ),
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.only(left: 8, top: 2),
          child: index % 2 == 0
              ? Text(
                  '${(index ~/ 2).toString().padLeft(2, '0')}:00',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                )
              : null,
        );
      }),
    );
  }

  Widget _dayColumn(DateTime date, double dayWidth) {
    double slotInterval = 30;
    return Consumer<TaskProvider>(
      builder: (context, taskProv, chlid) {
        final List<Task> tasks = taskProv.tasks.where((t) {
          return DateUtils.isSameDay(
            DateTime.fromMillisecondsSinceEpoch(t.dueDate),
            date,
          );
        }).toList();

        return Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(48, (index) {
                final double startTime = index * slotInterval;
                return DragTarget<Task>(
                  onAcceptWithDetails: (details) {
                    context.read<TaskProvider>().updateTask(
                      details.data.copyWith(
                        time: startTime.toInt(),
                        dueDate: date.millisecondsSinceEpoch,
                      ),
                    );
                  },
                  builder: (context, accpectedCandidates, rejectedCandidate) {
                    return Container(
                      height: slotInterval * pixelPerMinute,
                      decoration: BoxDecoration(
                        color: accpectedCandidates.isNotEmpty
                            ? Themes.tint200
                            : (DateUtils.isSameDay(DateTime.now(), date))
                            ? Themes.tint100
                            : Colors.transparent,
                        border: Border(
                          top: BorderSide(
                            color: index.isEven
                                ? Colors.grey.shade400
                                : Colors.grey.shade200,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),

            ...tasks.map((t) {
              return Positioned(
                top: t.time * pixelPerMinute,
                height: t.duration * pixelPerMinute,
                left: 4,
                right: 4,
                child: LongPressDraggable(
                  data: t,
                  feedback: Material(
                    child: SizedBox(
                      height: t.duration * pixelPerMinute,
                      width: dayWidth - 4,
                      child: _buildCard(t),
                    ),
                  ),
                  child: _buildCard(t),
                ),
              );
            }),

            Positioned(
              top:
                  pixelPerMinute *
                  (DateTime.now().hour * 60 + DateTime.now().minute),
              left: 0,
              right: 0,
              child: Divider(thickness: 2, color: Colors.red),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCard(Task event) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Themes.deepBlue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        event.title,
        style: Themes.caption.copyWith(
          color: Themes.surfaceLight,
          fontSize: 10,
        ),
      ),
    );
  }
}
