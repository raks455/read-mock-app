import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/core/di/locator.dart';
import 'package:readmock/presentation/pages/auth/pages/forgeot_password.dart';
import 'package:readmock/presentation/pages/auth/pages/register_screen.dart';
import 'package:readmock/presentation/pages/category/pages/category_screen.dart';
import 'package:readmock/presentation/pages/course_content/course_content_screen.dart';
import 'package:readmock/presentation/pages/home/home_screen.dart';
import 'package:readmock/presentation/pages/landing/pages/landing_screen.dart';
import 'package:readmock/presentation/pages/splash/splash_screen.dart';
import 'package:readmock/presentation/pages/test_module/bloc/cubit/mock_test_cubit_cubit.dart';

import '../domain/model/modelset.dart';
import '../presentation/pages/auth/pages/login_screen.dart';
import '../presentation/pages/test_module/pages/test_screen.dart';
import '../test_screen.dart';

class AppRouter {
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String landing = '/landing';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String changePassword = '/change-password';
  static const String changeLanguage = '/change-language';
  static const String changeTheme = '/change-theme';
  static const String category = '/category';
  static const String splash = '/';
  static const String courseContent = '/course-content';
  static const String testScreen = '/test-screen';
  static const String demoTest = '/demo-test';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());

      case forgotPassword:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());

      case landing:
        return MaterialPageRoute(builder: (_) => LandingScreen());

      case courseContent:
        return MaterialPageRoute(builder: (_) => CourseContentScreen());

      case demoTest:
        return MaterialPageRoute(
          builder: (context) => DemoTest(),
        );

      case testScreen:
        return MaterialPageRoute(
            builder: (_) => BlocProvider<MockTestCubitCubit>(
                  create: (context) => getInstance<MockTestCubitCubit>(),
                  child: TestScreen(
                    modelSet: settings.arguments as ModelSet,
                  ),
                ));

      case category:
        return MaterialPageRoute(
            builder: (_) => CategoryScreen(
                  isFirst: settings.arguments as bool,
                ));

      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                    child: Text('No route defined for ${settings.name}'),
                  ),
                ));

      // case register:
    }
  }
}
