import 'package:enently/app_them.dart';
import 'package:enently/auth/login_screen.dart';
import 'package:enently/auth/register_screen.dart';
import 'package:enently/edit-event.dart';
import 'package:enently/event_details.dart';
import 'package:enently/home_screen.dart';
import 'package:enently/models/event_model.dart';
import 'package:enently/widgets/create_event_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

///  flutter run --no-enable-impeller
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
        CreateEventScreen.routeName: (_) => CreateEventScreen(),
        // EventDetails.routeName: (_) => EventDetails(),
        EditEvent.routeName: (_) => EditEvent(),

      },
      onGenerateRoute: (settings) {
        if (settings.name == EventDetails.routeName) {
          final event = settings.arguments as EventModel;
          return MaterialPageRoute(
            builder: (_) => EventDetails(event: event),
          );
        }
        return null;
      },

      theme: App_Them.lightThem,
      darkTheme: App_Them.darkThem,
      themeMode: ThemeMode.light,
    );
  }
}
