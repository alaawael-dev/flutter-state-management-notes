import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/cubits/active_todo_count/active_todo_count_cubit.dart';
import 'package:todo_cubit/cubits/cubits.dart';
import 'package:todo_cubit/models/todo_model.dart';

class TodoHeader extends StatefulWidget {
  const TodoHeader({super.key});

  @override
  State<TodoHeader> createState() => _TodoHeaderState();
}

class _TodoHeaderState extends State<TodoHeader> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Todo", style: TextStyle(fontSize: 40)),
        BlocListener<TodoListCubit, TodoListState>(
          listener: (context, state) {
            final int activeTodoCount = state.todo
                .where((Todo todo) => !todo.completed)
                .toList()
                .length;
            context.read<ActiveTodoCountCubit>().calculateActiveTodoCount(
              activeTodoCount,
            );
          },
          child: BlocBuilder<ActiveTodoCountCubit, ActiveTodoCountState>(
            builder: (context, state) {
              return Text(
                "${state.activeCount} Items Left",
                style: TextStyle(fontSize: 20, color: Colors.redAccent),
              );
            },
          ),
        ),
      ],
    );
  }
}
