// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'filtered_todo_bloc.dart';

sealed class FilteredTodoEvent extends Equatable {
  const FilteredTodoEvent();

  @override
  List<Object> get props => [];
}

class CalculateFilteredTodoEvent extends FilteredTodoEvent {
  final List<Todo> filteredTodo;

  CalculateFilteredTodoEvent({required this.filteredTodo});

  @override
  String toString() => 'CalculateFilteredTodoEvent(filteredTodo: $filteredTodo)';

  @override
  List<Object> get props => [filteredTodo];
}
