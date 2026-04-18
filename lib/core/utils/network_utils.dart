import 'dart:io';

class NetworkUtils {
  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}

class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException([this.message = '', this.prefix]);

  @override
  String toString() {
    return '$prefix$message';
  }
}

class NoInternetException extends AppException {
  NoInternetException([String? message])
      : super(message ?? 'No internet connection', 'Error: ');
}

class TimeoutException extends AppException {
  TimeoutException([String? message])
      : super(message ?? 'Request timeout', 'Error: ');
}

class ApiException extends AppException {
  ApiException([String? message])
      : super(message ?? 'Something went wrong', 'Error: ');
}
