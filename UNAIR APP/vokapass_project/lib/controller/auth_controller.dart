import 'package:flutter/material.dart';

class AuthController {
  AuthController._();

  static final instance = AuthController._();
  final email = TextEditingController();
  final password = TextEditingController();
  final fullName = TextEditingController();
  final confirmPassword = TextEditingController();
  final rememberMe = ValueNotifier<bool>(true);
  final acceptedTerms = ValueNotifier<bool>(false);
  final passwordVisible = ValueNotifier<bool>(false);

  bool get canCreateAccount =>
      fullName.text.trim().isNotEmpty &&
      email.text.trim().contains('@') &&
      password.text.length >= 8 &&
      password.text == confirmPassword.text;
}
