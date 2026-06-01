class OtpState {

  final int resendSeconds;

  final bool canResend;

  final bool isLoading;

  const OtpState({

    this.resendSeconds = 60,

    this.canResend = false,

    this.isLoading = false,
  });

  OtpState copyWith({

    int? resendSeconds,

    bool? canResend,

    bool? isLoading,
  }) {

    return OtpState(

      resendSeconds:
          resendSeconds ??
          this.resendSeconds,

      canResend:
          canResend ??
          this.canResend,

      isLoading:
          isLoading ??
          this.isLoading,
    );
  }
}