import 'package:receipty/core/utils/password_validator.dart';

class AppValidators {

  /// REQUIRED
  static String? required(
    String? value,
  ) {

    if (value == null ||
        value.trim().isEmpty) {

      return 'This field is required';
    }

    return null;
  }

  /// EMAIL
  static String? email(
    String? value,
  ) {

    if (value == null ||
        value.trim().isEmpty) {

      return 'Email is required';
    }

    final emailRegex = RegExp(

      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!emailRegex.hasMatch(value)) {

      return 'Enter valid email';
    }

    return null;
  }

  /// PASSWORD
  static String? password(
    String? value,
  ) {

    if (value == null ||
        value.isEmpty) {

      return 'Password required';
    }

    if (!PasswordValidator
        .hasMinLength(value)) {

      return 'Minimum 8 characters';
    }

    if (!PasswordValidator
        .hasUpperCase(value)) {

      return 'Add uppercase letter';
    }

    if (!PasswordValidator
        .hasLowerCase(value)) {

      return 'Add lowercase letter';
    }

    if (!PasswordValidator
        .hasNumber(value)) {

      return 'Add at least 1 number';
    }

    if (!PasswordValidator
        .hasSymbol(value)) {

      return 'Add special character';
    }

    return null;
  }

  /// CONFIRM PASSWORD
  static String? confirmPassword({

    required String password,

    required String confirmPassword,
  }) {

    if (confirmPassword.isEmpty) {

      return 'Confirm password';
    }

    if (password != confirmPassword) {

      return 'Passwords do not match';
    }

    return null;
  }
}