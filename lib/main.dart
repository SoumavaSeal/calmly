import 'package:calmly/UI/pages/main_page.dart';
import 'package:calmly/UI/themes.dart';
import 'package:calmly/data/database/db.dart';
import 'package:calmly/data/providers/project_provider.dart';
import 'package:calmly/data/providers/task_provider.dart';
import 'package:calmly/data/repositories/project_repository.dart';
import 'package:calmly/data/repositories/task_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = Db.dbInstance;

  ProjectRepository projRepo = ProjectRepository(db: db);
  TaskRepository taskRepo = TaskRepository(db: db);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProjectProvider(repo: projRepo)..loadAll(),
        ),
        ChangeNotifierProvider(
          create: (_) => TaskProvider(repo: taskRepo)..loadAll(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'calmly',
      theme: Themes.lightTheme,
      home: const MainPage(),
    );
  }
}
