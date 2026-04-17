abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

class FirestoreException extends AppException {
  final String? code;
  const FirestoreException(super.message, {this.code});
}

class AuthException extends AppException {
  const AuthException(super.message);
}

class NetworkException extends AppException {
  const NetworkException()
    : super('Tidak ada koneksi internet. Periksa jaringan kamu.');
}

class NotFoundException extends AppException {
  const NotFoundException(super.message);
}
