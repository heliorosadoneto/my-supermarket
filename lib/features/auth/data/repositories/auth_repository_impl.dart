import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthLocalDataSource _dataSource;

  @override
  Future<Either<Failure, User>> loginWithGoogle() async {
    try {
      final user = await _dataSource.loginWithGoogle();
      return Right(user);
    } catch (_) {
      return Left(const UnknownFailure(message: 'Erro no login'));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final user = await _dataSource.getCurrentUser();
      if (user == null) {
        return Left(const CacheFailure(message: 'Não logado'));
      }
      return Right(user);
    } catch (_) {
      return Left(const CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _dataSource.logout();
      return const Right(null);
    } catch (_) {
      return Left(const UnknownFailure());
    }
  }
}
