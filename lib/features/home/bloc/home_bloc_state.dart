part of 'home_bloc_bloc.dart';

@immutable
sealed class HomeBlocState {}

final class HomeBlocInitial extends HomeBlocState {
  
}

final class HomeLoadingState extends HomeBlocState {}

final class HomeLoadedState extends HomeBlocState {
  final List<UserModelClass> userDatas;

  HomeLoadedState({required this.userDatas});
}

final class HomeErrorState extends HomeBlocState {}
