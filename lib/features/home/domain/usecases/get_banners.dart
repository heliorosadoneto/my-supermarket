import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/banner_promo.dart';
import '../repositories/banner_repository.dart';

class GetBannersUseCase {
  GetBannersUseCase(this._repository);

  final BannerRepository _repository;

  Future<Either<Failure, List<BannerPromo>>> call() => _repository.getBanners();
}
