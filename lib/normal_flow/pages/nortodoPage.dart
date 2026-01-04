import 'package:aimbeat_tech_project/normal_flow/NormalBloc/norTodoBloc.dart';
import 'package:aimbeat_tech_project/normal_flow/NormalBloc/norTodoEvent.dart';
import 'package:aimbeat_tech_project/normal_flow/NormalBloc/norTodoState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NorTodoPage extends StatelessWidget {
  NorTodoPage({super.key});
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo App')),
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
                    if (controller.text.isNotEmpty) {
                      context.read<NorTodoBloc>().add(NorAddTodo(controller.text));
                      controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<NorTodoBloc, NorTodoState>(
              builder: (_, state) {
                return ListView.builder(
                  itemCount: state.todos.length,
                  itemBuilder: (_, index) {
                    final todo = state.todos[index];
                    return ListTile(
                      leading: Checkbox(
                        value: todo.isDone,
                        onChanged: (_) {
                          context.read<NorTodoBloc>().add(NorToggleTodo(todo));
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
                          context.read<NorTodoBloc>().add(NorDeleteTodo(todo.id!));
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
