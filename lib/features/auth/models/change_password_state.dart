class ChangePasswordState {

  final bool obscureCurrentPassword;

  final bool obscureNewPassword;

  final bool obscureConfirmPassword;

  final bool isLoading;

  const ChangePasswordState({

    this.obscureCurrentPassword = true,

    this.obscureNewPassword = true,

    this.obscureConfirmPassword = true,

    this.isLoading = false,
  });

  ChangePasswordState copyWith({

    bool? obscureCurrentPassword,

    bool? obscureNewPassword,

    bool? obscureConfirmPassword,

    bool? isLoading,
  }) {

    return ChangePasswordState(

      obscureCurrentPassword:

          obscureCurrentPassword ??
          this.obscureCurrentPassword,

      obscureNewPassword:

          obscureNewPassword ??
          this.obscureNewPassword,

      obscureConfirmPassword:

          obscureConfirmPassword ??
          this.obscureConfirmPassword,

      isLoading:
          isLoading ??
          this.isLoading,
    );
  }
}