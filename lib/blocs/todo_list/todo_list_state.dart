part of 'todo_list_bloc.dart';


class TodoListState extends Equatable {
  final List<Todo> todos;

  TodoListState({required this.todos});

  factory TodoListState.initial() {
    return TodoListState(
      todos: [
        Todo(id: "1", description: "First task"),
        Todo(id: "2", description: "Second task"),
        Todo(id: "3", description: "Third task"),
      ],
    );
  }

  TodoListState copyWith({List<Todo>? todos}) {
    return TodoListState(todos: todos ?? this.todos);
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [todos];
}
