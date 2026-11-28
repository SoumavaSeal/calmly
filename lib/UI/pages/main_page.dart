import 'package:calmly/UI/pages/calendar_page.dart';
import 'package:calmly/UI/pages/home_page.dart';
import 'package:calmly/UI/pages/new_task.dart';
import 'package:calmly/UI/pages/task_page.dart';
import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<StatefulWidget> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _curIndex = 0;

  final List<Widget> _tabs = [
    HomePage(),
    TaskPage(),
    CalendarPage(),
    Center(child: Text("Tasks")),
    Center(child: Text("Tasks")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 10),
      body: _tabs[_curIndex],
      floatingActionButton: (_curIndex == 0)
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NewTask()),
                );
              },
              child: HeroIcon(HeroIcons.plus),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _curIndex,
        onTap: (index) {
          setState(() {
            _curIndex = index;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.documentCheck),
            label: "Tasks",
          ),
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.calendarDays),
            label: "Calendar",
          ),
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.arrowPathRoundedSquare),
            label: "Habbits",
          ),
          BottomNavigationBarItem(
            icon: HeroIcon(HeroIcons.bookmarkSquare),
            label: "Journal",
          ),
        ],
      ),
    );
  }
}
