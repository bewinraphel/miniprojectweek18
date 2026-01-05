import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:miniprojectbloc/bloc/bloc/todo_bloc.dart';
import 'package:miniprojectbloc/models/TodoModel.dart';
import 'package:miniprojectbloc/repository/todo_reopository.dart';
import 'package:miniprojectbloc/screen/tododetailpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final repo = TodoRepository();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo BLoC HTTP',
      home: BlocProvider(
        create: (_) => TodoBloc(repo)..add(LoadingTodo()),
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HTTP Todo App')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(child: TextField(controller: controller)),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    final title = controller.text.trim();
                    if (title.isNotEmpty) {
                      context.read<TodoBloc>().add(AddTodo(title));
                      controller.clear();
                    }
                    
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<TodoBloc, TodoState>(
              builder: (context, state) {
                if (state is TodoLoding) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is TodoLoaded) {
                  return ListView.builder(
                    itemCount: state.todos.length,
                    itemBuilder: (context, index) {
                      final todo = state.todos[index];
                      return ListTile(
                        title: GestureDetector(
                            onTap: () async {
                              Navigator.push<Todo>(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider.value(
                                    value: context.read<TodoBloc>(),
                                    child: TodoDetailsPage(todo: todo),
                                  ),
                                ),
                              );
                            },
                            child: Text(todo.title ?? "null")),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            context
                                .read<TodoBloc>()
                                .add(DeleteTodo(todo.id ?? 0));
                          },
                        ),
                      );
                    },
                  );
                } else if (state is TodoError) {
                  return Center(child: Text(state.messange));
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
