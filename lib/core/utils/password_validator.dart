class PasswordValidator {

  /// 8+ CHARACTERS
  static bool hasMinLength(
    String password,
  ) {

    return password.length >= 8;
  }

  /// 1 UPPERCASE
  static bool hasUpperCase(
    String password,
  ) {

    return RegExp(
      r'[A-Z]',
    ).hasMatch(password);
  }

  /// 1 LOWERCASE
  static bool hasLowerCase(
    String password,
  ) {

    return RegExp(
      r'[a-z]',
    ).hasMatch(password);
  }

  /// 1 NUMBER
  static bool hasNumber(
    String password,
  ) {

    return RegExp(
      r'[0-9]',
    ).hasMatch(password);
  }

  /// 1 SYMBOL
  static bool hasSymbol(
    String password,
  ) {

    return RegExp(
      r'[!@#$%^&*(),.?":{}|<>]',
    ).hasMatch(password);
  }

  /// VALID PASSWORD
  static bool isValid(
    String password,
  ) {

    return hasMinLength(password) &&
        hasUpperCase(password) &&
        hasLowerCase(password) &&
        hasNumber(password) &&
        hasSymbol(password);
  }
}