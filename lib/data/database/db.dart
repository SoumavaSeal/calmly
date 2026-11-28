import 'package:calmly/data/models/project.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Db {
  static Database? _db;
  static final Db dbInstance = Db._constructor();

  // Tables names
  final String projectTable = "PROJECTS";
  final String taskTable = "TASKS";

  Db._constructor();

  // getter
  Future<Database> get database async {
    if (_db != null) {
      return _db!;
    } else {
      _db = await getDatabase();
      return _db!;
    }
  }

  Future<Database> getDatabase() async {
    final databaseDirPath = await getDatabasesPath();

    final String databasePath = join(databaseDirPath, "calmly.db");

    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) async {
        // Create table for Projects.
        await _createProjectTable(db);

        // Create table for Tasks.
        await _createTaskTable(db);

        for (final p in Project.initialProjects) {
          await db.insert(projectTable, p.toMapInsert());
        }
      },
    );

    return database;
  }

  Future<void> _createProjectTable(Database db) async {
    await db.execute('''
      CREATE TABLE $projectTable (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          icon TEXT NOT NULL,
          color_id INTEGER NOT NULL,
          sort_order INTEGER NOT NULL,
          is_fav INTEGER NOT NULL,
          created_at INTEGER NOT NULL,
          updated_at INTEGER NOT NULL,
          deleted_at INTEGER
      )
    ''');
  }

  Future<void> _createTaskTable(Database db) async {
    await db.execute('''
      CREATE TABLE $taskTable (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          project_id INTEGER NOT NULL,
          priority INTEGER NOT NULL,
          due_date INTEGER NOT NULL,
          due_time INTEGER NOT NULL,
          duration INTEGER NOT NULL,
          is_completed INTEGER NOT NULL DEFAULT 0,
          FOREIGN KEY (project_id) REFERENCES $projectTable (id)
      )
    ''');
  }
}
