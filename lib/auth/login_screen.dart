import 'package:enently/auth/register_screen.dart';
import 'package:enently/widgets/default_elected_bottom.dart';
import 'package:enently/widgets/default_text_form_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = "login";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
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
              hintText: "email",
              prefixIconImageName: "email",
              Controller: emailController,
            ),
            SizedBox(height: 16),
            DefaultTextFormField(
              hintText: "password",
              prefixIconImageName: "passwordicon",
              Controller: passwordController,
            ),
            SizedBox(height: 24),
            DefaultElectedBottom(label: "Login", onPressed: login),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don’t Have Account ?",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: () => Navigator.of(
                    context,
                  ).pushReplacementNamed(RegisterScreen.routeName),
                  child: Text("Create Account"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void login() {}
}
