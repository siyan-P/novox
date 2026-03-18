part of 'search_expense_bloc.dart';

sealed class SearchExpenseState extends Equatable {
  const SearchExpenseState(this.filteredList);
  final List<String> filteredList;

  @override
  List<Object> get props => [filteredList];
}

final class SearchExpenseInitial extends SearchExpenseState {
  const SearchExpenseInitial() : super(const []);
}

final class SearchUpdated extends SearchExpenseState {
  const SearchUpdated({required List<String> filteredList})
      : super(filteredList);
}
