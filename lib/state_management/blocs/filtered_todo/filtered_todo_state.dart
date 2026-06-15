part of 'filtered_todo_bloc.dart';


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
