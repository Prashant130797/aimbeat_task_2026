import 'package:aimbeat_tech_project/features/data/model/todoModel.dart';

abstract class TodoRepository {
  Future<List<ToDoModel>> getTodos();
  Future<void> addTodo(String title);
  Future<void> toggleTodo(ToDoModel todo);
  Future<void> deleteTodo(int id);
}

