// ignore_for_file: public_member_api_docs, sort_constructors_first

part of 'filtered_todo_cubit.dart';

class FilteredTodoState extends Equatable {
  final List<Todo> filteredTodo;

  FilteredTodoState({required this.filteredTodo});

  factory FilteredTodoState.initial(){
    return FilteredTodoState(filteredTodo: []);
  }

  FilteredTodoState copyWith({
    List<Todo>? filteredTodo,
  }) {
    return FilteredTodoState(
      filteredTodo: filteredTodo ?? this.filteredTodo,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [filteredTodo];
}
