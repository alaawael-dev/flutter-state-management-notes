import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/cubits/cubits.dart';
import 'package:todo_cubit/models/todo_model.dart';

part 'active_todo_count_state.dart';

class ActiveTodoCountCubit extends Cubit<ActiveTodoCountState> {
  late final StreamSubscription todoSubscription;
  final int initialActiveTodoCount;
  final TodoListCubit todoListCubit;
  ActiveTodoCountCubit({required this.todoListCubit, required this.initialActiveTodoCount})
    : super(ActiveTodoCountState(activeCount: initialActiveTodoCount)) {
    todoSubscription = todoListCubit.stream.listen((
      TodoListState todoListState,
    ) {
      final int currentActiveCount = todoListState.todo
          .where((Todo todo) => !todo.completed)
          .toList()
          .length;
      emit(state.copyWith(activeCount: currentActiveCount));
    });
  }
  @override
  Future<void> close() {
    todoSubscription.cancel();
    return super.close();
  }
}
