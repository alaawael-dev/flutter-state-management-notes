import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/cubits/todo_list/todo_list_cubit.dart';
import 'package:todo_cubit/models/todo_model.dart';
import 'package:todo_cubit/view/widgets/show%20todo/show_background.dart';
import 'package:todo_cubit/view/widgets/show%20todo/todo_item.dart';

class DismissibleTodoItem extends StatelessWidget {
  final Todo todo;

  const DismissibleTodoItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(todo.id),
      background: const ShowBackground(direction: 0),
      secondaryBackground: const ShowBackground(direction: 1),
      onDismissed: (_) {
        context.read<TodoListCubit>().removeTodo(todo);
      },
      confirmDismiss: (_) {
        return showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return AlertDialog(
              title: Text('Are you sure?'),
              content: Text('Do you really want to delete?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text('NO'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text('YES'),
                ),
              ],
            );
          },
        );
      },
      child: SizedBox(height: 50, child: TodoItem(todo: todo)),
    );
  }
}
