// ignore_for_file: public_member_api_docs, sort_constructors_first

part of 'todo_list_cubit.dart';

class TodoListState extends Equatable {
  final List<Todo> todo;

  TodoListState({required this.todo});

  factory TodoListState.initial(){
    return TodoListState(todo: [
      Todo(id: "1" ,description: "Finish First App"),
      Todo(id: "2" ,description: "Finish Second App"),
      Todo(id: "3" ,description: "Finish Third App"),
      ]);
  }

  TodoListState copyWith({
    List<Todo>? todo,
  }) {
    return TodoListState(
      todo: todo ?? this.todo,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [todo];
}
