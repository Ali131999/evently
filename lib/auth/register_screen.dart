import 'package:enently/auth/login_screen.dart';
import 'package:enently/home_screen.dart';
import 'package:enently/widgets/default_elected_bottom.dart';
import 'package:enently/widgets/default_text_form_field.dart';
import 'package:enently/widgets/firebase_service.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = "register";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/Logo.png",
              height: MediaQuery.sizeOf(context).height * 0.2,
            ),
            SizedBox(height: 24),
            DefaultTextFormField(
              hintText: "Name",
              prefixIconImageName: "nameicon",
              Controller: nameController,
            ),
            SizedBox(height: 16),
            DefaultTextFormField(
              hintText: "email",
              prefixIconImageName: "email",
              Controller: emileController,
            ),
            SizedBox(height: 16),
            DefaultTextFormField(
              hintText: "password",
              prefixIconImageName: "passwordicon",
              Controller: passwordController,
            ),
            SizedBox(height: 20),
            DefaultElectedBottom(label: "Create Account", onPressed: register),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already Have Account ? ",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pushReplacementNamed(LoginScreen.routeName),
                  child: Text("Login"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void register() {
    FirebaseService.register(
      name: nameController.text,
      emile: emileController.text,
      password: passwordController.text,
    ).then((user) {
      Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
    });
  }
}
