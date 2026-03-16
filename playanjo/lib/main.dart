import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'services/api_service.dart';
import 'splash_screen.dart';

Future<void> main() async {

  /// Flutter Engine Init
  WidgetsFlutterBinding.ensureInitialized();

  /// ENV Load
  await dotenv.load(fileName: ".env");

  /// API + Cookies Init
  await ApiService.init();

  runApp(const MyMusicApp());
}

class MyMusicApp extends StatelessWidget {
  const MyMusicApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      title: "PlayAnjo",

      debugShowCheckedModeBanner: false,

      theme: ThemeData(

        brightness: Brightness.dark,

        scaffoldBackgroundColor: Colors.black,

        primaryColor: Colors.greenAccent,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),

        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.greenAccent,
          unselectedItemColor: Colors.white54,
        ),

      ),

      /// First Screen
      home: const SplashScreen(),

    );
  }
}