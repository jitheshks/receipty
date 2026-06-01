class LoginState {

  final bool obscurePassword;

  final bool isLoading;

  final String? errorMessage;

  const LoginState({

    this.obscurePassword = true,

    this.isLoading = false,

    this.errorMessage,
  });

  LoginState copyWith({

    bool? obscurePassword,

    bool? isLoading,

    String? errorMessage,
  }) {

    return LoginState(

      obscurePassword:
          obscurePassword ??
          this.obscurePassword,

      isLoading:
          isLoading ??
          this.isLoading,

      errorMessage:
          errorMessage,
    );
  }
}