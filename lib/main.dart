import 'package:enently/app_them.dart';
import 'package:enently/auth/login_screen.dart';
import 'package:enently/auth/register_screen.dart';
import 'package:enently/home_screen.dart';
import 'package:flutter/material.dart';

///   flutter run --no-enable-impeller
void main() {
  runApp(Evently());
}

class Evently extends StatelessWidget {
  const Evently({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        LoginScreen.routeName: (_) => LoginScreen(),
        RegisterScreen.routeName: (_) => RegisterScreen(),
      },
      theme: App_Them.lightThem,
      darkTheme: App_Them.darkThem,
      themeMode: ThemeMode.light,
    );
  }
}
