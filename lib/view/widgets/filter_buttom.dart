import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/state_management/blocs/todo_filter/todo_filter_bloc.dart';
import 'package:todo_cubit/models/todo_model.dart';

class FilterButton extends StatelessWidget {
  final Filter filter;

  const FilterButton({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    final currentFilter = context.watch<TodoFilterBloc>().state.filter;

    return TextButton(
      onPressed: () {
        context.read<TodoFilterBloc>().add(ChangeFilterEvent(newFilter: filter));
      },
      child: Text(
        filter == Filter.all
            ? "All"
            : filter == Filter.active
                ? "Active"
                : "Completed",
        style: TextStyle(
          fontSize: 18,
          color: currentFilter == filter ? Colors.blue : Colors.grey,
        ),
      ),
    );
  }
}