import 'package:flutter/material.dart';
import 'package:miniprojectbloc/models/TodoModel.dart';

class EditTodoPage extends StatefulWidget {
  final Todo todo;
  const EditTodoPage({super.key, required this.todo});

  @override
  State<EditTodoPage> createState() => _EditTodoPageState();
}

class _EditTodoPageState extends State<EditTodoPage> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo.title);
    _bodyController = TextEditingController(text: widget.todo.body);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Title')),
            TextField(
                controller: _bodyController,
                decoration: const InputDecoration(labelText: 'Body')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final updatedTodo = Todo(
                  id: widget.todo.id,
                  userId: widget.todo.userId,
                  title: _titleController.text,
                  body: _bodyController.text,
                );
                Navigator.pop(context, updatedTodo);
              },
              child: const Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}
