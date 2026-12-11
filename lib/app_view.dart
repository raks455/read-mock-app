import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/app_theme.dart';
import 'package:readmock/config/application.dart';
import 'package:readmock/presentation/common_bloc/application/application_bloc.dart';
import 'package:readmock/presentation/common_bloc/auth/auth_bloc.dart';

import 'config/routes_manager.dart';
import 'constant/enum.dart';
import 'navigator_key.dart';

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  NavigatorState get _navigator => navigatorKey.currentState!;
  void onNavigate(String route, {Object? arguments}) {
    _navigator.pushNamedAndRemoveUntil(route, (route) => false,
        arguments: arguments);
  }

  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ApplicationBloc, ApplicationState>(
        builder: (context, applicationState) {
      return MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: Application.debug,
        title: Application.title,
        theme: appTheme,
        onGenerateRoute: AppRouter.generateRoute,
        builder: (context, child) {
          return BlocListener<AuthBloc, AuthState>(
              listener: (context, state) {
                switch (state.status) {
                  case AuthStatus.loading:
                    onNavigate(AppRouter.splash);
                    break;

                  case AuthStatus.categoryNotSetup:
                    onNavigate(AppRouter.category, arguments: true);
                    break;

                  case AuthStatus.authenticated:
                    onNavigate(AppRouter.landing);
                    break;

                  case AuthStatus.unauthenticated:
                    onNavigate(AppRouter.login);
                    break;

                  case AuthStatus.unverified:
                    break;

                  case AuthStatus.profileNotSetup:
                    break;

                  case AuthStatus.appFirstOnboarded:
                    break;

                  default:
                    break;
                }
              },
              child: child!);
        },
      );
    });
  }
}
