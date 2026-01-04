import 'package:aimbeat_tech_project/features/data/model/todoModel.dart';

abstract class NorTodoEvent {}

class NorLoadTodos extends NorTodoEvent {}

class NorAddTodo extends NorTodoEvent {
  final String title;
  NorAddTodo(this.title);
}

class NorToggleTodo extends NorTodoEvent {
  final ToDoModel todo;
  NorToggleTodo(this.todo);
}

class NorDeleteTodo extends NorTodoEvent {
  final int id;
  NorDeleteTodo(this.id);
}
