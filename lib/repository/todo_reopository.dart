import 'dart:convert';

import 'package:miniprojectbloc/models/TodoModel.dart';
import 'package:http/http.dart' as http;

class TodoRepository {
  final String baseurl = 'https://jsonplaceholder.typicode.com';

  Future<List<Todo>> fetchTodod() async {
    final response = await http.get(
      Uri.parse('$baseurl/posts'),
      headers: {
        'Content-type': 'application/json; charset=UTF-8',
      },
    );
    // print(response.statusCode);
    // print(response.body);

    final List decoded = jsonDecode(response.body);

    return decoded.map((e) => Todo.fromJson(e)).toList();
  }

  Future<Todo> addTodo(String title) async {
    final body = json.encode({'title': title, 'body': 'hgfdhf', 'userId': 2});
    final response = await http.post(
        Uri.parse(
          '$baseurl/posts',
        ),
        body: body,
        headers: {'Content-type': 'application/json; charset=UTF-8'});

    if (response.statusCode == 201) {
      return Todo.fromJson(json.decode(response.body));
    } else {
      throw Exception('failed add todo');
    }
  }

  Future<Todo> update(Todo data) async {
    final body = json.encode({'title': data.title, 'body': data.body});
 
    final response = await http.put(Uri.parse('$baseurl/posts/1'), body: body);
    if (response.statusCode == 200) {
      return Todo.fromJson(json.decode(response.body));
    } else {
      throw Exception('failed add todo');
    }
  }

  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse('$baseurl/todos/$id'));
  }

  todoError(String messange) {
    return messange;
  }
}
