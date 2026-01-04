import 'package:aimbeat_tech_project/features/data/database/app_database.dart';
import 'package:aimbeat_tech_project/features/data/repo_impl/todo_repos_impl.dart';
import 'package:aimbeat_tech_project/features/domain/repository/todo_repository.dart';
import 'package:aimbeat_tech_project/features/domain/usecases/todo__usecases.dart';
import 'package:aimbeat_tech_project/features/presentation/bloc/todoBloc.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setup() {
  // getIt.registerLazySingleton(() => ToDoLocalDataSource());
    getIt.registerLazySingleton<ToDoLocalDataSource>(() => ToDoLocalDataSource.instance);
  getIt.registerLazySingleton<TodoRepository>(() => TodoReposImpl(getIt()));

  //Usecases
  getIt.registerLazySingleton(() => GetTodos(getIt()));
  getIt.registerLazySingleton(() => AddTodo(getIt()));
  getIt.registerLazySingleton(() => ToggleTodo(getIt()));
  getIt.registerLazySingleton(() => DeleteTodo(getIt()));

  //bloc
  getIt.registerFactory(() => TodoBloc(getIt(), getIt(), getIt(), getIt()));
}
