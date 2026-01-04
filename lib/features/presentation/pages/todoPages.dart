import 'package:aimbeat_tech_project/features/presentation/bloc/todoBloc.dart';
import 'package:aimbeat_tech_project/features/presentation/bloc/todoEvent.dart';
import 'package:aimbeat_tech_project/features/presentation/bloc/todoState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoPage extends StatelessWidget {
  TodoPage({super.key});
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo Clean Arch')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(hintText: 'Add todo'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    context.read<TodoBloc>().add(AddTodoEvent(controller.text));
                    controller.clear();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<TodoBloc, TodoState>(
              builder:
                  (_, state) => ListView.builder(
                    itemCount: state.todos.length,
                    itemBuilder: (_, i) {
                      final todo = state.todos[i];
                      print("the todos is ${todo.isDone}");
                      return ListTile(
                        leading: Checkbox(
                          value: todo.isDone,
                          onChanged: (_) {
                            context.read<TodoBloc>().add(ToggleTodoEvent(todo));
                          },
                        ),
                        title: Text(
                          todo.title,
                          style: TextStyle(
                            decoration:
                                todo.isDone ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            context.read<TodoBloc>().add(
                              DeleteTodoEvent(todo.id!),
                            );
                          },
                        ),
                      );
                    },
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
