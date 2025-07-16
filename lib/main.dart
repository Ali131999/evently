import 'package:enently/app_them.dart';
import 'package:enently/home_screen.dart';
import 'package:flutter/material.dart';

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
      routes: {HomeScreen.routeName: (_) => HomeScreen()},
      theme: App_Them.lightThem,
      darkTheme: App_Them.darkThem,
      themeMode:ThemeMode.light ,

    );
  }
}
