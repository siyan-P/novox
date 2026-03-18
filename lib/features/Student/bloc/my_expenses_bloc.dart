import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'my_expenses_event.dart';
part 'my_expenses_state.dart';

class MyExpensesBloc extends Bloc<MyExpensesEvent, MyExpensesState> {
  MyExpensesBloc() : super(MyExpensesInitial()) {
    on<SearchingEvent>(_searchList);
  }

  FutureOr<void> _searchList(
      SearchingEvent event, Emitter<MyExpensesState> emit) {
    emit(state.copyWith(data: event.data));
  }
}
