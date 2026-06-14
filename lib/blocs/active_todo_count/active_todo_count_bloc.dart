import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/blocs/todo_list/todo_list_bloc.dart';
import 'package:todo_cubit/models/todo_model.dart';

part 'active_todo_count_event.dart';
part 'active_todo_count_state.dart';

class ActiveTodoCountBloc
    extends Bloc<ActiveTodoCountEvent, ActiveTodoCountState> {
  late final StreamSubscription todoListSub;

  final int initialActiveTodoCount;
  final TodoListBloc todoListBloc;

  ActiveTodoCountBloc({
    required this.todoListSub,
    required this.initialActiveTodoCount,
    required this.todoListBloc,
  }) : super(ActiveTodoCountState(activeCount: initialActiveTodoCount)) {
    todoListSub = todoListBloc.stream.listen((TodoListState todoListState) {
      print('todoListState: $todoListState');
      final int currentActiveTodoCount = todoListState.todos
          .where((Todo todo) => !todo.completed)
          .toList()
          .length;
      add(CalculateActiveCountEvent(activeTodoCount: currentActiveTodoCount));
    });

    on<CalculateActiveCountEvent>((event, emit) {
      emit(state.copyWith(activeCount: event.activeTodoCount));
    });
  }
  @override
  Future<void> close() {
    todoListSub.cancel();
    return super.close();
  }
}
