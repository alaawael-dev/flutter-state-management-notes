import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/models/todo_model.dart' show Todo;
import 'package:todo_cubit/state_management/blocs/todo_list/todo_list_bloc.dart';

part 'active_todo_count_event.dart';
part 'active_todo_count_state.dart';

class ActiveTodoCountBloc
    extends Bloc<ActiveTodoCountEvent, ActiveTodoCountState> {
  late final StreamSubscription todoSubscription;
  final int initialActiveTodoCount;
  final TodoListBloc todoListBloc;
  ActiveTodoCountBloc({
    required this.initialActiveTodoCount,
    required this.todoListBloc,
  }) : super(ActiveTodoCountState(activeCount: initialActiveTodoCount)) {
    todoSubscription = todoListBloc.stream.listen((
      TodoListState todoListState,
    ) {
      final int currentActiveCount = todoListState.todo
          .where((Todo todo) => !todo.completed)
          .toList()
          .length;
      add(CalculateActiveTodoCountEvent(activeCount: currentActiveCount));
    });
    on<CalculateActiveTodoCountEvent>((event, emit) {
      emit(state.copyWith(activeCount: event.activeCount));
    });
  }
  @override
  Future<void> close() {
    todoSubscription.cancel();
    return super.close();
  }
}
