import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/models/todo_model.dart';

part 'todo_list_state.dart';

class TodoListCubit extends Cubit<TodoListState> {
  TodoListCubit() : super(TodoListState.initial());

  void addTodo(String todoDesc) {
    final newTodo = Todo(description: todoDesc);
    final newTodos = [...state.todo, newTodo];

    emit(state.copyWith(todo: newTodos));
  }

  void editTodo(String id, String todoDesc) {
    final newTodos = state.todo.map((Todo todo) {
      if (todo.id == id) {
        return Todo(id: id, description: todoDesc, completed: todo.completed);
      }
      return todo;
    }).toList();
    emit(state.copyWith(todo: newTodos));
  }

  void toggleTodo(String id) {
    final newTodos = state.todo.map((Todo todo) {
      if (todo.id == id) {
        return Todo(
          id: id,
          description: todo.description,
          completed: !todo.completed,
        );
      }
      return todo;
    }).toList();
    emit(state.copyWith(todo: newTodos));
  }

  void removeTodo(Todo todo) {
    final newTodos = state.todo.where((Todo t) => t.id != todo.id).toList();
    emit(state.copyWith(todo: newTodos));
  }
}
