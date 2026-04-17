import 'package:firebase_auth/firebase_auth.dart';
import 'app_exception.dart';

class FirebaseErrorHandler {
  static AppException handleFirestoreError(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return const FirestoreException(
          'Akses ditolak. Kamu tidak punya izin untuk operasi ini.',
          code: 'permission-denied',
        );
      case 'not-found':
        return const NotFoundException('Data tidak ditemukan.');
      case 'unavailable':
        return const NetworkException();
      case 'deadline-exceeded':
        return const FirestoreException(
          'Koneksi timeout. Coba lagi.',
          code: 'deadline-exceeded',
        );
      case 'resource-exhausted':
        return const FirestoreException(
          'Layanan sedang sibuk. Coba beberapa saat lagi.',
          code: 'resource-exhausted',
        );
      default:
        return FirestoreException(
          e.message ?? 'Terjadi kesalahan tidak diketahui.',
          code: e.code,
        );
    }
  }

  static AppException handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const AuthException('Email tidak terdaftar.');
      case 'wrong-password':
      case 'invalid-credential':
        return const AuthException('Email atau password salah.');
      case 'email-already-in-use':
        return const AuthException('Email sudah digunakan akun lain.');
      case 'invalid-email':
        return const AuthException('Format email tidak valid.');
      case 'weak-password':
        return const AuthException('Password terlalu lemah (min. 6 karakter).');
      case 'too-many-requests':
        return const AuthException(
          'Terlalu banyak percobaan. Coba lagi nanti.',
        );
      case 'network-request-failed':
        return const NetworkException();
      case 'user-disabled':
        return const AuthException('Akun ini telah dinonaktifkan.');
      default:
        return AuthException(e.message ?? 'Login gagal.');
    }
  }
}
