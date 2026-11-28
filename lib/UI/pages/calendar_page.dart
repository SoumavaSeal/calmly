import 'package:calmly/UI/themes.dart';
import 'package:calmly/UI/widgets/calendar_daily_view.dart';
import 'package:calmly/UI/widgets/calendar_monthly_view.dart';
import 'package:calmly/UI/widgets/calendar_weekly_view.dart';
import 'package:calmly/UI/widgets/custom_tab_button.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:intl/intl.dart';

class CalendarPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  int curMode = 0; // 0-Daily, 1-Weekly 2-Monthly
  DateTime curDate = DateTime.now();

  // Helper Functions
  String getTitle(int mode, DateTime date) {
    switch (mode) {
      case 0:
        {
          return DateFormat("EEEE").format(date);
        }
      case 1:
        {
          String month = DateFormat("MMM").format(date);
          DateTime weekStartDay = date.subtract(
            Duration(days: date.weekday - 1),
          );

          DateTime weekEndDay = weekStartDay.add(Duration(days: 6));

          return "$month ${weekStartDay.day.toString()}-${weekEndDay.day.toString()}";
        }
      case 2:
        {
          return DateFormat("MMMM").format(date);
        }
      default:
        {
          return "";
        }
    }
  }

  String getSubTitle(int mode, DateTime date) {
    switch (mode) {
      case 0:
        {
          return DateFormat("MMM d, yyyy").format(date);
        }
      case 1:
        {
          DateTime firstDayYear = DateTime(date.year, 1, 1);
          int diff = date.difference(firstDayYear).inDays;
          int week = (diff - 1) ~/ 7 + 1;
          return "Week $week  ${date.year}";
        }
      case 2:
        {
          return DateFormat("yyyy").format(date);
        }
      default:
        {
          return "";
        }
    }
  }

  DateTime prevDate(int mode, DateTime date) {
    switch (mode) {
      case 0:
        return date.subtract(Duration(days: 1));
      case 1:
        return date.subtract(Duration(days: 7));
      case 2:
        return date.copyWith(day: 1, month: date.month - 1);
      default:
        return date;
    }
  }

  DateTime nextDate(int mode, DateTime date) {
    switch (mode) {
      case 0:
        return date.add(Duration(days: 1));
      case 1:
        return date.add(Duration(days: 7));
      case 2:
        return date.copyWith(day: 1, month: date.month + 1);
      default:
        return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15),
      child: Column(
        spacing: 20,
        children: [
          AppBar(
            titleSpacing: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text(getTitle(curMode, curDate), style: Themes.title),
                Text(
                  getSubTitle(curMode, curDate),
                  style: Themes.secondary.copyWith(
                    color: Themes.secondaryTextLight,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                onPressed: () {
                  setState(() {
                    curDate = prevDate(curMode, curDate);
                  });
                },
                icon: HeroIcon(HeroIcons.chevronLeft, size: 24),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    curDate = nextDate(curMode, curDate);
                  });
                },
                icon: HeroIcon(HeroIcons.chevronRight, size: 24),
              ),
            ],
          ),

          Container(
            padding: EdgeInsetsGeometry.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              color: Color(0xffEAE9E3),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CustomTabButton(
                    label: "Day",
                    onClick: () {
                      setState(() {
                        curMode = 0;
                      });
                    },
                    bgColor: (curMode == 0) ? Themes.surfaceLight : null,
                  ),
                ),
                Expanded(
                  child: CustomTabButton(
                    label: "Week",
                    onClick: () {
                      setState(() {
                        curMode = 1;
                      });
                    },
                    bgColor: (curMode == 1) ? Themes.surfaceLight : null,
                  ),
                ),
                Expanded(
                  child: CustomTabButton(
                    label: "Month",
                    onClick: () {
                      setState(() {
                        curMode = 2;
                      });
                    },
                    bgColor: (curMode == 2) ? Themes.surfaceLight : null,
                  ),
                ),
              ],
            ),
          ),

          if (curMode == 0) CalendarDailyView(selDate: curDate),
          if (curMode == 1) CalendarWeeklyView(selDate: curDate),
          if (curMode == 2) CalendarMonthlyView(selDate: curDate),
        ],
      ),
    );
  }
}
