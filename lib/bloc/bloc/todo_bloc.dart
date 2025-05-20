import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:miniprojectbloc/models/TodoModel.dart';
import 'package:miniprojectbloc/repository/todo_reopository.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;
  TodoBloc(this.repository) : super(TodoInitial()) {
    on<LoadingTodo>((event, emit) async {
      emit((TodoLoding()));
      try {
        final todo = await repository.fetchTodod();
        emit(TodoLoaded(todo));
      } catch (e) {
        emit(repository.todoError('Failed to loaded todos'));
      }
    });
    //////////post/////////
    on<AddTodo>((event, emit) async {
      if (state is TodoLoaded) {
        final currentstae = state as TodoLoaded;
        final newtodo = await repository.addTodo(event.title);
        emit(TodoLoaded(([...currentstae.todos, newtodo])));
      }
    });
    ////////update
    on<UpdateTodo>((event, emit) {
      if (state is TodoLoaded) {
        final currentState = state as TodoLoaded;
        final updatedList = currentState.todos.map((todo) {
          return todo.id == event.todo.id ? event.todo : todo;
        }).toList();
        emit(TodoLoaded(updatedList));
      }
    });

    on<DeleteTodo>((event, emit) async {
      if (state is TodoLoaded) {
        final currentState = state as TodoLoaded;
        await repository.deleteTodo(event.id);
        emit(TodoLoaded(
            currentState.todos.where((t) => t.id != event.id).toList()));
      }
    });
  }
}
