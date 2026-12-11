import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:readmock/data/request/login_request.dart';
import 'package:readmock/domain/repository/auth_repository.dart';

import '../../../../../core/utils/local_prefs.dart';
import '../../../../../data/response/login_response.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthRepository _authRepository;
  final LocalPrefs _localPrefs;

  LoginBloc(
    this._authRepository,
    this._localPrefs,
  ) : super(LoginInitial()) {
    on<performLoginEvent>(_onPerformLoginEvent);
  }

  Future<void> _onPerformLoginEvent(
      performLoginEvent event, Emitter<LoginState> emit) async {
    var request = LoginRequest(
      email: emailController.text,
      password: passwordController.text,
    );
    emit(LoginLoading());
    final response = await _authRepository.login(request);
    response.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (data) {
        _localPrefs.saveAccessToken(data.token!);

        _localPrefs.saveCurrentLoginEmail(data.user?.email ?? '');
        emit(LoginSuccess(data));
      },
    );
  }

  //clean up controllers

  void cleanUpControllers() {
    emailController.clear();
    passwordController.clear();
  }

  // CleanUp Controllers
  @override
  Future<void> close() async {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
}
