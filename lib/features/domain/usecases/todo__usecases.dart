import 'package:aimbeat_tech_project/features/data/model/todoModel.dart';
import 'package:aimbeat_tech_project/features/domain/repository/todo_repository.dart';

class GetTodos {
  final TodoRepository repo;
  GetTodos(this.repo);
  Future<List<ToDoModel>> call() => repo.getTodos();
}

class AddTodo {
  final TodoRepository repo;
  AddTodo(this.repo);
  Future<void> call(String title) => repo.addTodo(title);
}

class ToggleTodo {
  final TodoRepository repo;
  ToggleTodo(this.repo);
  Future<void> call(ToDoModel todo) => repo.toggleTodo(todo);
}

class DeleteTodo {
  final TodoRepository repo;
  DeleteTodo(this.repo);

  Future<void> call(int id) => repo.deleteTodo(id);
}
