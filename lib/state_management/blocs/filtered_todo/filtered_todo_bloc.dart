import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/models/todo_model.dart';
import 'package:todo_cubit/state_management/blocs/todo_filter/todo_filter_bloc.dart';
import 'package:todo_cubit/state_management/blocs/todo_list/todo_list_bloc.dart';
import 'package:todo_cubit/state_management/blocs/todo_search/todo_search_bloc.dart';

part 'filtered_todo_event.dart';
part 'filtered_todo_state.dart';

class FilteredTodoBloc extends Bloc<FilteredTodoEvent, FilteredTodoState> {
  final List<Todo> initialTodo;
  late final StreamSubscription todoSearchSub;
  late final StreamSubscription todoListSub;
  late final StreamSubscription todoFilterSub;
  final TodoSearchBloc todoSearchBloc;
  final TodoFilterBloc todoFilterBloc;
  final TodoListBloc todoListBloc;
  FilteredTodoBloc({
    required this.initialTodo,
    required this.todoSearchBloc,
    required this.todoFilterBloc,
    required this.todoListBloc,
  }) : super(FilteredTodoState(filteredTodo: initialTodo)) {
    todoSearchSub = todoSearchBloc.stream.listen((
      TodoSearchState todoSearchstarte,
    ) {
      setFilteredTodos();
    });
    todoListSub = todoListBloc.stream.listen((TodoListState todoListstarte) {
      setFilteredTodos();
    });
    todoFilterSub = todoFilterBloc.stream.listen((
      TodoFilterState todoFilterstarte,
    ) {
      setFilteredTodos();
    });
    on<CalculateFilteredTodoEvent>((event, emit) {
      emit(state.copyWith(filteredTodo: event.filteredTodo));
    });
  }
  void setFilteredTodos() {
    List<Todo> _filteredTodos;

    switch (todoFilterBloc.state.filter) {
      case Filter.active:
        _filteredTodos = todoListBloc.state.todo
            .where((Todo todo) => !todo.completed)
            .toList();
      case Filter.completed:
        _filteredTodos = todoListBloc.state.todo
            .where((Todo todo) => todo.completed)
            .toList();
      default:
        _filteredTodos = todoListBloc.state.todo;
        break;
    }
    if (todoSearchBloc.state.searchTerm.isNotEmpty) {
      _filteredTodos = _filteredTodos
          .where(
            (Todo todo) => todo.description.toLowerCase().contains(
              todoSearchBloc.state.searchTerm,
            ),
          )
          .toList();
    }
    add(CalculateFilteredTodoEvent(filteredTodo: _filteredTodos));
  }

  @override
  Future<void> close() {
    todoFilterSub.cancel();
    todoListSub.cancel();
    todoSearchSub.cancel();
    return super.close();
  }
}
