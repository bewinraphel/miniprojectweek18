part of 'todo_bloc.dart';

@immutable
abstract class TodoEvent {}

class LoadingTodo extends TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  AddTodo(this.title);
}

class ToggleTodo extends TodoEvent {
  final Todo todo;
  ToggleTodo(this.todo);
}

class UpdateTodo extends TodoEvent {
  final Todo todo;
  UpdateTodo(this.todo);
}

class DeleteTodo extends TodoEvent {
  final int id;
  DeleteTodo(this.id);
}
