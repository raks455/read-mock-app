import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/core/notificaition/local_notification_services.dart';
import 'package:readmock/core/utils/local_prefs.dart';
import 'package:readmock/domain/repository/auth_repository.dart';

import '../../../constant/enum.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LocalPrefs _localPrefs;
  final AuthRepository _authRepository;
  AuthBloc(
    this._authRepository,
    this._localPrefs,
  ) : super(const AuthState.unknown()) {
    on<AuthCheck>(_onAuthCheck);
  }

  _onAuthCheck(AuthEvent event, Emitter<AuthState> emit) async {
    print('AuthBloc: _onAuthCheck');

    final accessToken = await _localPrefs.getAccessToken();
    final category = await _localPrefs.getExamCategory();

    print('AuthBloc: accessToken: $accessToken');

    var result = await _authRepository.getProfile();

    result.fold((failer) {
      log('AuthBloc: _onAuthCheck: $failer');
      if (failer.message == 'user_not_found')
      // clear cache
      {
        _localPrefs.clearAll();

        emit(const AuthState.unauthenticated());
      } else {
        // _localPrefs.clearAll();
        emit(const AuthState.unauthenticated());
      }
    }, (data) {
      emit(const AuthState.authenticated());
      LocalNotificationService.setupInteractedMessage();

      _localPrefs.saveUser(data.user!);

      //
      log('category: ${category?.title ?? 'null'}');

      if (category == null) {
        emit(const AuthState.categoryNotSetup());
      }
    });

    // if (accessToken != null && accessToken.isNotEmpty) {
    //   emit(const AuthState.authenticated());
    //   print(categoryId);
    //   if (categoryId == null) {
    //     emit(const AuthState.categoryNotSetup());
    //   }
    // } else {
    //   emit(const AuthState.unauthenticated());
    // }
  }

  void setCateogry(List<String> categoryId) {
    _localPrefs.saveCategory(categoryId);

    add(AuthCheck());
  }
}
