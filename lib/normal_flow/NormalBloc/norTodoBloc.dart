import 'package:aimbeat_tech_project/features/data/database/app_database.dart';
import 'package:aimbeat_tech_project/features/data/model/todoModel.dart';
import 'package:aimbeat_tech_project/normal_flow/NormalBloc/norTodoEvent.dart';
import 'package:aimbeat_tech_project/normal_flow/NormalBloc/norTodoState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NorTodoBloc extends Bloc<NorTodoEvent, NorTodoState> {
  final ToDoLocalDataSource db = ToDoLocalDataSource.instance;

  NorTodoBloc() : super(NorTodoState([])) {
    on<NorLoadTodos>(_loadTodos);
    on<NorAddTodo>(_addTodo);
    on<NorToggleTodo>(_toggleTodo);
    on<NorDeleteTodo>(_deleteTodo);
  }

  Future<void> _loadTodos(
    NorLoadTodos event,
    Emitter<NorTodoState> emit,
  ) async {
    final todos = await db.gettoDo();
    emit(NorTodoState(todos));
  }

  Future<void> _addTodo(NorAddTodo event, Emitter<NorTodoState> emit) async {
    await db.addToDo(ToDoModel(title: event.title));
    add(NorLoadTodos());
  }

  Future<void> _toggleTodo(
    NorToggleTodo event,
    Emitter<NorTodoState> emit,
  ) async {
    await db.update(event.todo.copyWith(isDone: !event.todo.isDone));
    add(NorLoadTodos());
  }

  Future<void> _deleteTodo(
    NorDeleteTodo event,
    Emitter<NorTodoState> emit,
  ) async {
    await db.deleteTodo(event.id);
    add(NorLoadTodos());
  }
}
