import 'package:aimbeat_tech_project/features/data/database/app_database.dart';
import 'package:aimbeat_tech_project/features/data/model/todoModel.dart';
import 'package:aimbeat_tech_project/features/domain/repository/todo_repository.dart';

class TodoReposImpl extends TodoRepository {
  final ToDoLocalDataSource toDoLocalDataSourcel;
  TodoReposImpl(this.toDoLocalDataSourcel);

  @override
  Future<void> addTodo(String title) {
    return toDoLocalDataSourcel.addToDo(ToDoModel(title: title));
  }

  @override
  Future<List<ToDoModel>> getTodos() {
    return toDoLocalDataSourcel.gettoDo();
  }

  @override
  Future<void> toggleTodo(ToDoModel todo) {
    return toDoLocalDataSourcel.update(
      ToDoModel(title: todo.title, id: todo.id, isDone: !todo.isDone),
    );
  }

  @override
  Future<void> deleteTodo(int id) {
    return toDoLocalDataSourcel.deleteTodo(id);
  }
}
