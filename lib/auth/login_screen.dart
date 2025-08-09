import 'package:enently/auth/register_screen.dart';
import 'package:enently/home_screen.dart';
import 'package:enently/ui-utils.dart';
import 'package:enently/widgets/default_elected_bottom.dart';
import 'package:enently/widgets/default_text_form_field.dart';
import 'package:enently/widgets/firebase_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = "login";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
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
                validator: (value) {
                  if (value == null || value.length < 5) {
                    return "Invalid Email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              DefaultTextFormField(
                hintText: "password",
                prefixIconImageName: "passwordIcon",
                Controller: passwordController,
                validator: (value) {
                  if (value == null || value.length < 8) {
                    return "Invalid Password";
                  }
                  return null;
                },
                isPassword: true,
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
      ),
    );
  }

  void login() {
    if (formKey.currentState!.validate()) {
      FirebaseService.login(
            emile: emailController.text,
            password: passwordController.text,
          )
          .then((user) {
            Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
          })
          .catchError((error) {
            String? errorMessage;
            if (error is FirebaseAuthException) {
              errorMessage = error.message;
            }
            UiUtils.showErrorMessage(errorMessage);
          });
    }
  }
}
