import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'basic_auth_event.dart';
part 'basic_auth_state.dart';

class BasicAuthBloc extends Bloc<BasicAuthEvent, BasicAuthState> {
  BasicAuthBloc() : super(const BasicAuthState()) {
    on<EmailChanged>(_emailChanged);
    on<PasswordChanged>(_passwordChanged);
    on<NameChanged>(_nameChanged);
    on<FormSubmit>(_formSubmited);
    on<LoginSubmit>(_login);
  }

  //final AuthRepo _authRepo;

  FutureOr<void> _emailChanged(
    EmailChanged event,
    Emitter<BasicAuthState> emit,
  ) {
    emit(state.copyWith(email: event.email));
  }

  FutureOr<void> _passwordChanged(
    PasswordChanged event,
    Emitter<BasicAuthState> emit,
  ) {
    emit(state.copyWith(password: event.password));
  }

  FutureOr<void> _nameChanged(NameChanged event, Emitter<BasicAuthState> emit) {
    emit(state.copyWith(name: event.name));
  }

  Future<void> _formSubmited(
    FormSubmit event,
    Emitter<BasicAuthState> emit,
  ) async {
    //navigate to screen
  }

  FutureOr<void> _login(LoginSubmit event, Emitter<BasicAuthState> emit) async {
    //navigate to screen
  }
}
