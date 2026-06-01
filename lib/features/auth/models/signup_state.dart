class SignupState {

  final bool obscurePassword;

  final bool isLoading;

  final String? errorMessage;

  const SignupState({

    this.obscurePassword = true,

    this.isLoading = false,

    this.errorMessage,
  });

  SignupState copyWith({

    bool? obscurePassword,

    bool? isLoading,

    String? errorMessage,
  }) {

    return SignupState(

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