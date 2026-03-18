import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'search_expense_event.dart';
part 'search_expense_state.dart';

class SearchExpenseBloc extends Bloc<SearchExpenseEvent, SearchExpenseState> {
  
  final List<String> allItems;
  SearchExpenseBloc({required this.allItems})
      : super(const SearchExpenseInitial()) {
    on<OnSearchingQueryEvent>(_onSearchUpdating);
  }

  FutureOr<void> _onSearchUpdating(
      OnSearchingQueryEvent event, Emitter<SearchExpenseState> emit) {
    final filterdItems = allItems
        .where((element) =>
            element.toLowerCase().contains(event.query.toLowerCase()))
        .toList();
    emit(SearchUpdated(filteredList: filterdItems));
  }
}
