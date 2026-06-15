import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/models/todo_model.dart';

part 'filtered_todo_state.dart';

class FilteredTodoCubit extends Cubit<FilteredTodoState> {
  final List<Todo> initialTodo;

  FilteredTodoCubit({required this.initialTodo})
    : super(FilteredTodoState(filteredTodo: initialTodo));
  void setFilteredTodos(Filter filter, List<Todo> todo, String searchTerm) {
    List<Todo> _filteredTodos;

    switch (filter) {
      case Filter.active:
        _filteredTodos = todo.where((Todo todo) => !todo.completed).toList();
      case Filter.completed:
        _filteredTodos = todo.where((Todo todo) => todo.completed).toList();
      default:
        _filteredTodos = todo;
        break;
    }
    if (searchTerm.isNotEmpty) {
      _filteredTodos = _filteredTodos
          .where(
            (Todo todo) => todo.description.toLowerCase().contains(searchTerm),
          )
          .toList();
    }
    emit(state.copyWith(filteredTodo: _filteredTodos));
  }
}
