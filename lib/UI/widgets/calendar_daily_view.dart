import 'package:calmly/UI/themes.dart';
import 'package:calmly/data/models/task.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Helper Class for handling multiple overlapping tasks
class ClusteredTasks {
  Task task;
  int clusterId;
  int columnId;

  ClusteredTasks({
    required this.task,
    required this.clusterId,
    required this.columnId,
  });
}

class CalendarDailyView extends StatefulWidget {
  final DateTime selDate;

  const CalendarDailyView({super.key, required this.selDate});

  @override
  State<StatefulWidget> createState() => _CalendarDailtViewState();
}

class _CalendarDailtViewState extends State<CalendarDailyView> {
  final double pixelPerMinute = 1.0;
  final int slotInterval = 30;
  final double leftStart = 60;
  final double rightStart = 12;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollToCurrentTime();
  }

  @override
  void didUpdateWidget(covariant CalendarDailyView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!DateUtils.isSameDay(oldWidget.selDate, widget.selDate)) {
      _scrollToCurrentTime();
    }
  }

  void _scrollToCurrentTime() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      final now = DateTime.now();
      final double target = (now.hour * 60 + now.minute) * 1.0;
      final max = _scrollController.position.maxScrollExtent;
      _scrollController.animateTo(
        (target - 300).clamp(0.0, max),
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        controller: _scrollController,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double availableWidth =
                constraints.maxWidth - leftStart - rightStart;

            return SizedBox(
              height: 24 * 60 * pixelPerMinute,
              child: Consumer<TaskProvider>(
                builder: (context, taskProv, child) {
                  final List<Task> tasks = taskProv.tasks.where((t) {
                    final taskDate = DateTime.fromMillisecondsSinceEpoch(
                      t.dueDate,
                    );
                    return taskDate.year == widget.selDate.year &&
                        taskDate.month == widget.selDate.month &&
                        taskDate.day == widget.selDate.day;
                  }).toList();

                  final sortedTasks = List.of(tasks)
                    ..sort((a, b) {
                      int timeDifference = a.time.compareTo(b.time);
                      return (timeDifference == 0)
                          ? b.duration.compareTo(a.duration)
                          : timeDifference;
                    });

                  // Grouping
                  int clusterId = 0;
                  int currentClusterEndTime = 0;
                  int curTaskColumn = 0;

                  List<ClusteredTasks> placedTasks = [];
                  Map<int, int> totalColumns = {};

                  for (final t in sortedTasks) {
                    if (t.time < currentClusterEndTime) {
                      curTaskColumn = curTaskColumn + 1;
                    } else {
                      currentClusterEndTime = t.time + t.duration;
                      clusterId = clusterId + 1;
                      curTaskColumn = 1;
                    }
                    ClusteredTasks temp = ClusteredTasks(
                      task: t,
                      clusterId: clusterId,
                      columnId: curTaskColumn,
                    );
                    totalColumns[clusterId] = curTaskColumn;
                    placedTasks.add(temp);
                  }

                  return Stack(
                    children: [
                      // Background
                      Column(
                        children: List.generate(48, (index) {
                          final startPos = index * slotInterval;
                          return DragTarget<Task>(
                            onAcceptWithDetails: (details) {
                              context.read<TaskProvider>().updateTask(
                                details.data.copyWith(time: startPos),
                              );
                            },

                            builder: (context, candidateData, rejectedData) {
                              final isHovering = candidateData.isNotEmpty;
                              return Container(
                                height: slotInterval * pixelPerMinute,
                                decoration: BoxDecoration(
                                  color: isHovering
                                      ? Themes.tint200
                                      : Colors.transparent,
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
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      )
                                    : null,
                              );
                            },
                          );
                        }),
                      ),

                      ...placedTasks.map((placedTask) {
                        final Task task = placedTask.task;
                        final double colWidth =
                            availableWidth /
                            totalColumns[placedTask.clusterId]!;
                        final double leftPos =
                            leftStart + colWidth * (placedTask.columnId - 1);
                        return Positioned(
                          top: task.time * pixelPerMinute,
                          left: leftPos,
                          width: colWidth - 2,
                          // right: 12,
                          height: task.duration * pixelPerMinute,
                          child: LongPressDraggable<Task>(
                            data: task,
                            axis: Axis.vertical, // Restrict dragging vertically
                            feedback: Material(
                              elevation: 6,
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                width: colWidth - 2,
                                height: task.duration * pixelPerMinute,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Themes.tint200,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  task.title,
                                  style: const TextStyle(
                                    color: Themes.primaryTextLight,
                                  ),
                                ),
                              ),
                            ),
                            childWhenDragging: Opacity(
                              opacity: 0.3,
                              child: _buildEventCard(task),
                            ),
                            child: _buildEventCard(task),
                          ),
                        );
                      }),

                      // ...tasks.map((task) {
                      //   return Positioned(
                      //     top: task.time * pixelPerMinute,
                      //     left: 60,
                      //     right: 12,
                      //     height: task.duration * pixelPerMinute,
                      //     child: LongPressDraggable<Task>(
                      //       data: task,
                      //       axis: Axis.vertical, // Restrict dragging vertically
                      //       feedback: Material(
                      //         elevation: 6,
                      //         borderRadius: BorderRadius.circular(8),
                      //         child: Container(
                      //           width: MediaQuery.of(context).size.width - 72,
                      //           height: task.duration * pixelPerMinute,
                      //           padding: const EdgeInsets.all(8),
                      //           decoration: BoxDecoration(
                      //             color: Colors.red,
                      //             borderRadius: BorderRadius.circular(8),
                      //           ),
                      //           child: Text(
                      //             task.title,
                      //             style: const TextStyle(color: Colors.white),
                      //           ),
                      //         ),
                      //       ),
                      //       childWhenDragging: Opacity(
                      //         opacity: 0.3,
                      //         child: _buildEventCard(task),
                      //       ),
                      //       child: _buildEventCard(task),
                      //     ),
                      //   );
                      // }),
                      Positioned(
                        top:
                            (DateTime.now().hour * 60 + DateTime.now().minute) *
                            pixelPerMinute,
                        left: 0,
                        right: 0,
                        child: Divider(color: Colors.red, thickness: 2),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEventCard(Task event) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Themes.deepBlue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        event.title,
        style: TextStyle(
          color: Themes.surfaceLight,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
