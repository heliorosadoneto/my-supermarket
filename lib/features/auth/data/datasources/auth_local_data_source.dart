import '../../domain/entities/user.dart';

abstract class AuthLocalDataSource {
  Future<User?> getCurrentUser();
  Future<User> loginWithGoogle();
  Future<void> logout();
}
