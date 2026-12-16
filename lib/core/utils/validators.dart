import 'package:evently/core/extension/context_extension.dart';
import 'package:flutter/material.dart';

class Validators {
  static String? validateName(String? input, BuildContext context) {
    if (input == null || input.trim().isEmpty) {
      return context.Localizations.enterYourName;
    } else if (input.trim().length < 3) {
      return context.Localizations.enterValidName;
    }
    return null;
  }

  static String? validateEmail(String? input, BuildContext context) {
    if (input == null || input.trim().isEmpty) {
      return context.Localizations.enterYourEmail;
    } else if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(input.trim())) {
      return context.Localizations.enterValidEmail;
    }
    return null;
  }

  static String? validatePassword(String? input, BuildContext context) {
    if (input == null || input.isEmpty) {
      return context.Localizations.enterYourPassword;
    } else if (input.length < 6) {
      return context.Localizations.passwordTooShort;
    } else if (!RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$',
    ).hasMatch(input)) {
      return context.Localizations.enterStrongPassword;
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? input,
    String password,
    BuildContext context,
  ) {
    if (input == null || input.isEmpty) {
      return context.Localizations.confirmYourPassword;
    } else if (input != password) {
      return context.Localizations.passwordsDoNotMatch;
    }
    return null;
  }
}
