import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:indrive/screens/author_screens/get_started_screen.dart';
import 'package:indrive/splash/splash_screen.dart';

import 'apis/auth.dart';
import 'apis/session_manager.dart';
import 'controllers/favorites_controller.dart';
import 'controllers/socket_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionManager.initSession();
  Get.put(SocketController());
  Get.put(FavoriteController());
  final isLoggedIn = await SessionManager.isLoggedIn();
  Get.put(Auth());

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required bool isLoggedIn});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: SplashScreen(), // start screen;
    );
  }
}
