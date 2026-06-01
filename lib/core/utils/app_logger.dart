import 'package:flutter/foundation.dart';

class AppLogger {

  /// INFO
  static void info(
    Object? message,
  ) {

    debugPrint(
      message.toString(),
    );
  }

  /// ERROR
  static void error(

    Object error,

    StackTrace stackTrace,
  ) {

    debugPrint(
      error.toString(),
    );

    debugPrint(
      stackTrace.toString(),
    );
  }
}