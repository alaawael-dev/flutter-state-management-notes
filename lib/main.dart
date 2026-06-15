import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/state_management/blocs/active_todo_count/active_todo_count_bloc.dart';
import 'package:todo_cubit/state_management/blocs/filtered_todo/filtered_todo_bloc.dart';
import 'package:todo_cubit/state_management/blocs/todo_filter/todo_filter_bloc.dart';
import 'package:todo_cubit/state_management/blocs/todo_list/todo_list_bloc.dart';
import 'package:todo_cubit/state_management/blocs/todo_search/todo_search_bloc.dart';
import 'package:todo_cubit/view/pages/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoFilterBloc>(create: (context) => TodoFilterBloc()),
        BlocProvider<TodoListBloc>(create: (context) => TodoListBloc()),
        BlocProvider<TodoSearchBloc>(create: (context) => TodoSearchBloc()),
        BlocProvider<ActiveTodoCountBloc>(
          create: (context) => ActiveTodoCountBloc(
            initialActiveTodoCount: context
                .read<TodoListBloc>()
                .state
                .todo
                .length,
            todoListBloc: BlocProvider.of<TodoListBloc>(context),
          ),
        ),
        BlocProvider<FilteredTodoBloc>(
          create: (context) => FilteredTodoBloc(
            initialTodo: context.read<TodoListBloc>().state.todo,
            todoFilterBloc: BlocProvider.of<TodoFilterBloc>(context),
            todoListBloc: BlocProvider.of<TodoListBloc>(context),
            todoSearchBloc: BlocProvider.of<TodoSearchBloc>(context),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TODOS',
        theme: ThemeData(),
        home: TodoPage(),
      ),
    );
  }
}
