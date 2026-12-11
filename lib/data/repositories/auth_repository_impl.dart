import 'package:dartz/dartz.dart';
import 'package:readmock/core/errors/failure.dart';
import 'package:readmock/data/request/forgot_password_request.dart';
import 'package:readmock/data/request/register.request.dart';
import 'package:readmock/presentation/pages/auth/pages/forgeot_password.dart';

import '../../constant/config.dart';

import '../../core/errors/exceptions.dart';
import '../../core/networks/network_info.dart';
import '../../domain/repository/auth_repository.dart';
import '../source/remote/remote_source.dart';
import '../request/login_request.dart';
import '../response/login_response.dart';

class AuthRepositoryImpl implements AuthRepository {
  final RemoteSource _remoteSource;
  final NetworkInfo _networkInfo;
  AuthRepositoryImpl(this._remoteSource, this._networkInfo);

  @override
  EitherData<LoginResponse> login(LoginRequest loginRequest) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.login(loginRequest);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<LoginResponse> register(RegisterRequest registerRequest) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.register(registerRequest);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<String> forgotPassword(ForgotPasswordRequest request) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.forgotPassword(request);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<String> verifyOtp(ForgotPasswordRequest request) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.verifyOtp(request);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<String> resetPassword(ForgotPasswordRequest request) async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.resetPassword(request);
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  EitherData<LoginResponse> getProfile() async {
    if (await _networkInfo.isConnected()) {
      try {
        final response = await _remoteSource.getProfile();
        return Right(response);
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }
}
