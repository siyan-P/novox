part of 'my_expenses_bloc.dart';

class MyExpensesState extends Equatable {
  final List<String> data;
  const MyExpensesState({required this.data});

  MyExpensesState copyWith({List<String>? data}) {
    return MyExpensesState(data: data ?? this.data);
  }

  @override
  List<Object> get props => [data];
}

final class MyExpensesInitial extends MyExpensesState {
  MyExpensesInitial() : super(data: []);
}
