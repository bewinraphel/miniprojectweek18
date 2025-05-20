import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniprojectbloc/bloc/bloc/todo_bloc.dart';
import 'package:miniprojectbloc/models/TodoModel.dart';
import 'package:miniprojectbloc/screen/editpage.dart';

class TodoDetailsPage extends StatelessWidget {
  final Todo todo;
  const TodoDetailsPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Todo Details')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ID: ${todo.id}'),
              Text('User ID: ${todo.userId}'),
              Text('Title: ${todo.title}',
                  style: const TextStyle(fontSize: 18)),
              Text('Body: ${todo.body}', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final updatedTodo = await Navigator.push<Todo>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditTodoPage(todo: todo),
                    ),
                  );
                  if (updatedTodo != null) {
                    context.read<TodoBloc>().add(UpdateTodo(updatedTodo));
                  }
                },
                child: const Text('Edit'),
              ),
            ],
          ),
        ));
  }
}
