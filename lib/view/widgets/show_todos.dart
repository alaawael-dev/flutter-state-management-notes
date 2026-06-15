import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/state_management/blocs/filtered_todo/filtered_todo_bloc.dart';
import 'package:todo_cubit/view/widgets/show%20todo/dismissable.dart';

class ShowTodos extends StatelessWidget {
  const ShowTodos({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<FilteredTodoBloc>().state.filteredTodo;
    return ListView.separated(
      shrinkWrap: true,
      primary: false,
      itemCount: todos.length,
      separatorBuilder: (BuildContext context, int index) {
        return Divider(color: Colors.grey);
      },
      itemBuilder: (BuildContext context, int index) {
        return DismissibleTodoItem(todo: todos[index]);
      },
    );
  }
}