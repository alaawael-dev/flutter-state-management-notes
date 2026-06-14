import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/cubits/cubits.dart';
import 'package:todo_cubit/models/todo_model.dart';

part 'filtered_todo_state.dart';

class FilteredTodoCubit extends Cubit<FilteredTodoState> {
  final List<Todo> initialTodo;

  late final StreamSubscription todoSearchSub;
  late final StreamSubscription todoListSub;
  late final StreamSubscription todoFilterSub;

  final TodoSearchCubit todoSearchCubit;
  final TodoFilterCubit todoFilterCubit;
  final TodoListCubit todoListCubit;
  FilteredTodoCubit({
    required this.initialTodo,
    required this.todoSearchCubit,
    required this.todoFilterCubit,
    required this.todoListCubit,
  }) : super(FilteredTodoState(filteredTodo: initialTodo)) {
    todoSearchSub = todoSearchCubit.stream.listen((
      TodoSearchState todoSearchstarte,
    ) {
      setFilteredTodos();
    });
    todoListSub = todoListCubit.stream.listen((TodoListState todoListstarte) {
      setFilteredTodos();
    });
    todoFilterSub = todoFilterCubit.stream.listen((
      TodoFilterState todoFilterstarte,
    ) {
      setFilteredTodos();
    });
  }
  void setFilteredTodos() {
    List<Todo> _filteredTodos;

    switch (todoFilterCubit.state.filter) {
      case Filter.active:
        _filteredTodos = todoListCubit.state.todo
            .where((Todo todo) => !todo.completed)
            .toList();
      case Filter.completed:
        _filteredTodos = todoListCubit.state.todo
            .where((Todo todo) => todo.completed)
            .toList();
      default:
        _filteredTodos = todoListCubit.state.todo;
        break;
    }
    if (todoSearchCubit.state.searchTerm.isNotEmpty) {
      _filteredTodos = _filteredTodos
          .where(
            (Todo todo) => todo.description.toLowerCase().contains(
              todoSearchCubit.state.searchTerm,
            ),
          )
          .toList();
    }
    emit(state.copyWith(filteredTodo: _filteredTodos));
  }

  @override
  Future<void> close() {
    todoFilterSub.cancel();
    todoListSub.cancel();
    todoSearchSub.cancel();
    return super.close();
  }
}
