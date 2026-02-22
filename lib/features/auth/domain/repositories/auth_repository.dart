import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> loginWithGoogle();
  Future<Either<Failure, User>> getCurrentUser();
  Future<Either<Failure, void>> logout();
}
