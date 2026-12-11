import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:readmock/config/size_config.dart';
import 'package:readmock/common_bloc.dart';
import 'package:readmock/core/notificaition/local_notification_services.dart';
import 'app_view.dart';
import 'core/di/locator.dart';

//backgroud Push Notification
Future<void> backgroundPushNotification(RemoteMessage message) async {
  try {} catch (e) {}
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initAppModule();
  setupFirebase();
  runApp(const MyApp());
}

//Firebase initialization
void setupFirebase() async {
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(backgroundPushNotification);
  await LocalNotificationService().setUpFirebaseNotification();
}

void setupApp() async {}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: CommonBloc.blocProviders,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return OrientationBuilder(
            builder: (context, orientation) {
              SizeConfig().init(constraints, orientation);
              return const AppView();
            },
          );
        },
      ),
    );
  }
}
