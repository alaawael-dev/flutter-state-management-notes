// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'todo_list_bloc.dart';

sealed class TodoListEvent extends Equatable {
  const TodoListEvent();

  @override
  List<Object> get props => [];
}

class AddTodoEvent extends TodoListEvent {
  final String desc;

  AddTodoEvent({required this.desc});

  @override
  String toString() => 'AddTodoEvent(desc: $desc)';

  @override
  List<Object> get props => [desc];
}

class EditTodoEvent extends TodoListEvent {
  final String id;
  final String desc;

  EditTodoEvent({required this.id, required this.desc});

  @override
  String toString() => 'EditTodoEvent(id: $id, desc: $desc)';

  @override
  List<Object> get props => [id, desc];
}

class RemoveTodoEvent extends TodoListEvent {
  final Todo todo;

  RemoveTodoEvent({required this.todo});

  @override
  String toString() => 'RemoveTodoEvent(todo: $todo)';

  @override
  List<Object> get props => [todo];
}

class ToggleTodoEvent extends TodoListEvent {
  final String id;

  ToggleTodoEvent({required this.id});

  @override
  String toString() => 'ToggleTodoEvent(id: $id)';

  @override
  List<Object> get props => [id];
}
