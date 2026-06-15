import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/state_management/blocs/active_todo_count/active_todo_count_bloc.dart';

class TodoHeader extends StatelessWidget {
  const TodoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Todo", style: TextStyle(fontSize: 40)),
        BlocBuilder<ActiveTodoCountBloc, ActiveTodoCountState>(
          builder: (context, state) {
            return Text(
              "${state.activeCount} Items Left",
              style: TextStyle(fontSize: 20, color: Colors.redAccent),
            );
          },
        ),
      ],
    );
  }
}