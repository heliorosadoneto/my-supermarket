import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/banner_promo.dart';
import '../../domain/repositories/banner_repository.dart';
import '../datasources/banner_local_data_source.dart';

class BannerRepositoryImpl implements BannerRepository {
  BannerRepositoryImpl(this._dataSource);

  final BannerLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<BannerPromo>>> getBanners() async {
    try {
      return Right(_dataSource.getBanners());
    } catch (_) {
      return Left(const CacheFailure(message: 'Erro ao carregar banners'));
    }
  }
}
