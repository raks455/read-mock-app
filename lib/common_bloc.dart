import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/domain/model/course_content.dart';
import 'package:readmock/presentation/pages/category/bloc/category/category_cubit.dart';
import 'package:readmock/presentation/pages/exam/bloc/modelset_bundle_cubit/modelset_bundle_cubit_cubit.dart';
import 'package:readmock/presentation/pages/home/home_bloc/home_cubit.dart';
import 'package:readmock/presentation/pages/landing/bloc/landing_cubit/landing_cubit.dart';
import 'package:readmock/presentation/pages/noticeboard/bloc/notice_bloc_cubit.dart';
import 'package:readmock/presentation/pages/profile/profile_bloc/profile_cubit.dart';

import 'core/di/locator.dart';
import 'presentation/pages/course_content/bloc/bloc/course_content_cubit.dart';
import 'presentation/pages/course_content/bloc/cubit/course_content_purchase_cubit.dart';
import 'presentation/common_bloc/auth/auth_bloc.dart';
import 'presentation/pages/auth/blocs/login/login_bloc.dart';
import 'presentation/pages/auth/blocs/register/register_bloc.dart';
import 'presentation/common_bloc/application/application_bloc.dart';

class CommonBloc {
  static final List<BlocProvider> blocProviders = [
    BlocProvider<ApplicationBloc>(
        create: (context) => getInstance<ApplicationBloc>()),
    BlocProvider<AuthBloc>(
        create: (context) => getInstance<AuthBloc>()..add(AuthCheck())),
    BlocProvider<LoginBloc>(create: (context) => getInstance<LoginBloc>()),
    BlocProvider<RegisterBloc>(
        create: (context) => getInstance<RegisterBloc>()),
    BlocProvider<CategoryCubit>(
        create: (context) => getInstance<CategoryCubit>()..getCategories()),
    BlocProvider<LandingCubit>(create: (context) {
      return getInstance<LandingCubit>();
    }),
    BlocProvider<HomeCubit>(
        create: (context) => getInstance<HomeCubit>()
          ..getCategories()
          ..getCategoryDetails()
          ..getNoticeList()),
    BlocProvider<ProfileCubit>(
        create: (context) => getInstance<ProfileCubit>()..getUser()),
    BlocProvider<NoticeBlocCubit>(
        create: (context) => getInstance<NoticeBlocCubit>()..getNoticeList()),
    BlocProvider<CourseContentCubit>(
        create: (context) =>
            getInstance<CourseContentCubit>()..getCourseContent()),
    BlocProvider<CourseContentPurchaseCubit>(
        create: (context) => getInstance<CourseContentPurchaseCubit>()),
    BlocProvider<ModelsetBundleCubitCubit>(
        create: (context) => getInstance<ModelsetBundleCubitCubit>()),
  ];
}
