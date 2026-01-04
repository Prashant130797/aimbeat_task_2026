import 'package:aimbeat_tech_project/features/domain/usecases/todo__usecases.dart';
import 'package:aimbeat_tech_project/features/presentation/bloc/todoEvent.dart';
import 'package:aimbeat_tech_project/features/presentation/bloc/todoState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodos getTodos;
  final AddTodo addTodo;
  final ToggleTodo toggleTodo;
  final DeleteTodo deleteTodo;

  TodoBloc(this.getTodos, this.addTodo, this.toggleTodo, this.deleteTodo)
    : super(TodoState([])) {
    on<LoadTodos>((_, emit) async {
      emit(TodoState(await getTodos()));
    });

    on<AddTodoEvent>((event, _) async {
      await addTodo(event.title);
      add(LoadTodos());
    });

    on<ToggleTodoEvent>((event, _) async {
      await toggleTodo(event.todo);
      add(LoadTodos());
    });

    on<DeleteTodoEvent>((event, _) async {
      await deleteTodo(event.id);
      add(LoadTodos());
    });
  }
}
