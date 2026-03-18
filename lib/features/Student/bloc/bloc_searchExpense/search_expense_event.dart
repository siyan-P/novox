part of 'search_expense_bloc.dart';

sealed class SearchExpenseEvent extends Equatable {
  const SearchExpenseEvent();

  @override
  List<Object> get props => [];
}

class OnSearchingQueryEvent extends SearchExpenseEvent {
  
  final String query;
  const OnSearchingQueryEvent({required this.query});
  

  @override
  List<Object> get props => [query];
}
