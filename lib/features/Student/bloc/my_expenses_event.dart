part of 'my_expenses_bloc.dart';

sealed class MyExpensesEvent extends Equatable {
  const MyExpensesEvent();

  @override
  List<Object> get props => [];
}

class SearchingEvent extends MyExpensesEvent {
  final List<String> data;
  const SearchingEvent({required this.data});
}
