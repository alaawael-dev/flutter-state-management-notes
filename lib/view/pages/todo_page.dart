import 'package:flutter/material.dart';
import 'package:todo_cubit/view/widgets/create_todo.dart';
import 'package:todo_cubit/view/widgets/search_and_filter.dart';
import 'package:todo_cubit/view/widgets/show_todos.dart';
import 'package:todo_cubit/view/widgets/todo_header.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              children: [
                TodoHeader(),
                CreateTodo(),
                SizedBox(height: 40),
                SearchAndFilter(),
                SizedBox(height: 10),
                ShowTodos(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
