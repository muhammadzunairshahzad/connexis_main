import 'dart:io';

import 'package:connexistechnologies/route_generator.dart';
import 'package:connexistechnologies/screens/auth/login_screen.dart';
import 'package:connexistechnologies/screens/home/home_screen.dart';
import 'package:connexistechnologies/screens/splash/splash.dart';
import 'package:connexistechnologies/services/auth_service.dart';
import 'package:connexistechnologies/services/socketio_service.dart';
import 'package:connexistechnologies/utilities/core/global_variable.dart';
import 'package:connexistechnologies/utilities/storage/secure_storage.dart';
import 'package:connexistechnologies/values/colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

//TODO::removed once SSL issue is fixed
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

// final AuthService _authService = AuthService();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  SecureStorage secureStorage = SecureStorage();
  var _token = await secureStorage.readStore('token');
  // String _landingRoute = _token.isNotEmpty ? HomeScreen.id : LoginScreen.id;
  String _landingRoute = SplashScreen.id;
  // SocketIoService.initialize();
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );

  HttpOverrides.global = new MyHttpOverrides();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(MyApp(
    initialRoute: _landingRoute,
  ));
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: AppColors.primary, // status bar color
  ));
}

class MyApp extends StatelessWidget {
  final initialRoute;

  MyApp({required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    // _authService.context = context;
    return MaterialApp(
      title: 'Connexis',
      debugShowCheckedModeBanner: false,
      initialRoute: initialRoute,
      onGenerateRoute: RouteGenerator.generateRoute,
      navigatorKey: GlobalVariable.navState,
      theme: ThemeData(
        colorScheme: ColorScheme.light(primary: AppColors.primary),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );
  }
}
