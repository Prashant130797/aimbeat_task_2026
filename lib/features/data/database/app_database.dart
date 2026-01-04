import 'package:aimbeat_tech_project/features/data/model/todoModel.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class ToDoLocalDataSource {
  static final ToDoLocalDataSource instance = ToDoLocalDataSource._();
  ToDoLocalDataSource._();

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final dbPath = join(await getDatabasesPath(), 'todo.db');
    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE todos (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          is_done INTEGER
        )''');
      },
    );
  }

  Future<List<ToDoModel>> gettoDo() async {
    final database = await db;
    final result = await database.query('todos');
    return result.map((e) => ToDoModel.fromMap(e)).toList();
  }

  Future<void> addToDo(ToDoModel todoMdl) async {
    final database = await db;
    await database.insert('todos', todoMdl.toMap());
  }

  Future<void> update(ToDoModel todo) async {
    final database = await db;
    await database.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  Future<void> deleteTodo(int id) async {
  final database = await db;
  await database.delete(
    'todos',
    where: 'id = ?',
    whereArgs: [id],
  );
}

}
