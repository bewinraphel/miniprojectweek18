part of 'todo_bloc.dart';

@immutable
abstract class TodoState {}

 class TodoInitial extends TodoState {}

 class TodoLoding extends TodoState {}

 class TodoLoaded extends TodoState {
  final List<Todo> todos;
  TodoLoaded(this.todos);
}

 class TodoError extends TodoState {
  final String messange;
  TodoError(this.messange);
}
