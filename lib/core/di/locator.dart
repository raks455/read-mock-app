import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:readmock/data/repositories/exam_category_impl.dart';
import 'package:readmock/data/source/remote/remote_source_impl.dart';
import 'package:readmock/domain/repository/exam_repository.dart';
import 'package:readmock/presentation/common_bloc/auth/auth_bloc.dart';
import 'package:readmock/presentation/pages/category/bloc/category/category_cubit.dart';
import 'package:readmock/presentation/pages/home/home_bloc/home_cubit.dart';
import 'package:readmock/presentation/pages/profile/profile_bloc/profile_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/source/remote/remote_source.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repository/auth_repository.dart';
import '../../presentation/common_bloc/application/application_bloc.dart';
import '../../presentation/pages/auth/blocs/forgot_password/forgot_password_cubit.dart';
import '../../presentation/pages/auth/blocs/login/login_bloc.dart';
import '../../presentation/pages/auth/blocs/register/register_bloc.dart';
import '../../presentation/pages/course_content/bloc/bloc/course_content_cubit.dart';
import '../../presentation/pages/course_content/bloc/cubit/course_content_purchase_cubit.dart';
import '../../presentation/pages/exam/bloc/modelset_bundle_cubit/modelset_bundle_cubit_cubit.dart';
import '../../presentation/pages/landing/bloc/landing_cubit/landing_cubit.dart';
import '../../presentation/pages/noticeboard/bloc/notice_bloc_cubit.dart';
import '../../presentation/pages/test_module/bloc/cubit/mock_test_cubit_cubit.dart';
import '../api/api.dart';

import '../networks/network_info.dart';
import '../utils/local_prefs.dart';

var getInstance = GetIt.instance;

Future<void>? initAppModule() async {
// Asyncronous registration

  final sharedPreferences = await SharedPreferences.getInstance();

  // SharedPreferences
  getInstance.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

// dio
  getInstance.registerLazySingleton<Dio>(() => Api().dio);

  //NetworkInfo

  getInstance.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

// DataSource
  getInstance.registerLazySingleton<RemoteSource>(
      () => RemoteSourceImpl(getInstance()));

// LocalPreferences
  getInstance.registerLazySingleton<LocalPrefs>(
      () => LocalPrefs(sharedPreferences: getInstance()));

// // Repository
  getInstance.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(getInstance(), getInstance()));
  getInstance.registerLazySingleton<ExamCategoryRepository>(
      () => ExamCategoryImpl(getInstance(), getInstance()));

// Bloc
  initAllModule();
}

void initAllModule() {
  getInstance.registerLazySingleton<HomeCubit>(() => HomeCubit());
  getInstance.registerLazySingleton<ApplicationBloc>(() => ApplicationBloc());
  getInstance.registerLazySingleton<AuthBloc>(
      () => AuthBloc(getInstance(), getInstance()));
  getInstance.registerFactory<LoginBloc>(
      () => LoginBloc(getInstance(), getInstance()));
  getInstance.registerFactory<RegisterBloc>(
      () => RegisterBloc(getInstance(), getInstance()));

  getInstance.registerFactory<ForgotPasswordCubit>(
      () => ForgotPasswordCubit(getInstance()));
  getInstance
      .registerFactory<CategoryCubit>(() => CategoryCubit(getInstance()));
  getInstance.registerFactory<LandingCubit>(() => LandingCubit());

  getInstance.registerFactory<ProfileCubit>(() => ProfileCubit());

  getInstance.registerFactory<NoticeBlocCubit>(() => NoticeBlocCubit());

  getInstance.registerFactory<CourseContentCubit>(
      () => CourseContentCubit(getInstance()));

  getInstance.registerFactory<CourseContentPurchaseCubit>(
      () => CourseContentPurchaseCubit(getInstance()));

  getInstance.registerFactory<ModelsetBundleCubitCubit>(
      () => ModelsetBundleCubitCubit(getInstance()));

  getInstance.registerFactory<MockTestCubitCubit>(
      () => MockTestCubitCubit(getInstance()));
}
