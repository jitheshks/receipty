import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:receipty/core/services/supabase_service.dart';

class AuthService {

  /// SIGN UP
  Future<AuthResponse> signUp({

    required String name,

    required String email,

    required String password,
  }) async {

    return await SupabaseService
        .client
        .auth
        .signUp(

      email: email,

      password: password,

      data: {
        'name': name,
      },
    );
  }

  /// VERIFY EMAIL OTP
  Future<AuthResponse> verifyOtp({

    required String email,

    required String token,
  }) async {

    return await SupabaseService
        .client
        .auth
        .verifyOTP(

      email: email,

      token: token,

      type: OtpType.signup,
    );
  }

  /// RESEND OTP
  Future<void> resendOtp({

    required String email,
  }) async {

    await SupabaseService
        .client
        .auth
        .resend(

      type: OtpType.signup,

      email: email,
    );
  }

  /// LOGIN
  Future<AuthResponse> login({

    required String email,

    required String password,
  }) async {

    return await SupabaseService
        .client
        .auth
        .signInWithPassword(

      email: email,

      password: password,
    );
  }

  /// CHANGE PASSWORD
  Future<void> changePassword({

    required String newPassword,
  }) async {

    await SupabaseService
        .client
        .auth
        .updateUser(

      UserAttributes(
        password: newPassword,
      ),
    );
  }

  /// LOGOUT
  Future<void> logout() async {

    await SupabaseService
        .client
        .auth
        .signOut();
  }

  /// CURRENT USER
  User? get currentUser {

    return SupabaseService
        .client
        .auth
        .currentUser;
  }
}