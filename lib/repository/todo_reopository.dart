import 'dart:convert';

import 'package:miniprojectbloc/models/TodoModel.dart';
import 'package:http/http.dart' as http;

class TodoRepository {
  final String baseurl = 'https://jsonplaceholder.typicode.com';

  Future<List<Todo>> fetchTodod() async {
    final response = await http.get(Uri.parse(baseurl));

    if (response.statusCode == 200) {
      final List decoded = jsonDecode(response.body);

      return decoded.map((e) => Todo.fromJson(e)).toList();
    } else {
      throw Exception('failure to lad');
    }
  }

  Future<Todo> addTodo(String title) async {
    final response = await http.post(
        Uri.parse(
          baseurl,
        ),
        body: json.encode({
          'titlle': title,
          'completed': false,
        }),
        headers: {"Content-Type": 'applcation/json'});

    if (response.statusCode == 201) {
      return Todo.fromJson(json.decode(response.body));
    } else {
      throw Exception('failed add todo');
    }
  }

  Future<void> toggleTodo(Todo todo) async {
    await http.put(
      Uri.parse('$baseurl/todos/${todo.id}'),
      body: json.encode({"completed": !todo.completed}),
      headers: {"Content-Type": "application/json"},
    );
  }

  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse('$baseurl/todos/$id'));
  }
}
