import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/cubits/cubits.dart';
import 'package:todo_cubit/view/widgets/show%20todo/dismissable.dart';

class ShowTodos extends StatelessWidget {
  const ShowTodos({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<FilteredTodoCubit>().state.filteredTodo;
    return MultiBlocListener(
      listeners: [
        BlocListener<TodoListCubit, TodoListState>(
          listener: (context, state) {
            context.read<FilteredTodoCubit>().setFilteredTodos(
              context.read<TodoFilterCubit>().state.filter,
              state.todo,
              context.read<TodoSearchCubit>().state.searchTerm,
            );
          },
        ),
        BlocListener<TodoFilterCubit, TodoFilterState>(
          listener: (context, state) {
            context.read<FilteredTodoCubit>().setFilteredTodos(
              state.filter,
              context.read<TodoListCubit>().state.todo,
              context.read<TodoSearchCubit>().state.searchTerm,
            );
          },
        ),
        BlocListener<TodoSearchCubit, TodoSearchState>(
          listener: (context, state) {
            context.read<FilteredTodoCubit>().setFilteredTodos(
              context.read<TodoFilterCubit>().state.filter,
              context.read<TodoListCubit>().state.todo,
              state.searchTerm,
            );
          },
        ),
      ],
      child: ListView.separated(
        shrinkWrap: true,
        primary: false,
        itemCount: todos.length,
        separatorBuilder: (BuildContext context, int index) {
          return Divider(color: Colors.grey);
        },
        itemBuilder: (BuildContext context, int index) {
          return DismissibleTodoItem(todo: todos[index]);
        },
      ),
    );
  }
}
