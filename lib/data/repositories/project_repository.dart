import 'package:calmly/data/database/db.dart';
import 'package:calmly/data/models/project.dart';

class ProjectRepository {
  final Db db;

  const ProjectRepository({required this.db});

  Future<List<Project>> getAll() async {
    final tempDB = await db.database;
    final rows = await tempDB.query(
      db.projectTable,
      where: 'deleted_at IS NULL',
      orderBy: "sort_order DESC",
    );

    return rows.map(Project.fromMap).toList();
  }

  Future<int> insert(Project project) async {
    final tempDB = await db.database;

    return tempDB.insert(db.projectTable, project.toMapInsert());
  }

  Future<int> update(Project project) async {
    final tempDB = await db.database;

    return tempDB.update(
      db.projectTable,
      project.toMap(),
      where: 'id = ?',
      whereArgs: [project.id],
    );
  }

  /// Soft-deletes a project by stamping `deleted_at`.
  Future<int> delete(int id) async {
    final tempDB = await db.database;
    final now = DateTime.now().millisecondsSinceEpoch;

    return tempDB.update(
      db.projectTable,
      {'deleted_at': now, 'updated_at': now},
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [id],
    );
  }
}
