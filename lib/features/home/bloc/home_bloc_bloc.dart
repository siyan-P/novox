import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../models/user_models.dart';
import 'package:http/http.dart' as http;
part 'home_bloc_event.dart';
part 'home_bloc_state.dart';

class HomeBlocBloc extends Bloc<HomeBlocEvent, HomeBlocState> {
  HomeBlocBloc() : super(HomeBlocInitial()) {
    on<HomeBlocEvent>(homeBlocEvent);
  }

  FutureOr<void> homeBlocEvent(
      HomeBlocEvent event, Emitter<HomeBlocState> emit) async {
    emit(HomeLoadingState());
    try {
      final response = await http
          .get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));

      if (response.statusCode == 200) {
        final List<dynamic> responseData = json.decode(response.body);
        List<UserModelClass> userData =
            responseData.map((json) => UserModelClass.fromJson(json)).toList();

        emit(HomeLoadedState(userDatas: userData));
      } else {
        emit(HomeErrorState());
      }
    } catch (e) {
      emit(HomeErrorState());
    }
  }
}
