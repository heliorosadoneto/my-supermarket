import '../../domain/entities/user.dart';
import 'auth_local_data_source.dart';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  User? _currentUser;

  @override
  Future<User?> getCurrentUser() async => _currentUser;

  @override
  Future<User> loginWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _currentUser = const User(
      id: '1',
      name: 'Usuário Demo',
      email: 'demo@mysupermarket.com',
      avatarUrl: null,
    );
    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }
}
