import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failures.dart';
import '../entities/banner_promo.dart';

abstract class BannerRepository {
  Future<Either<Failure, List<BannerPromo>>> getBanners();
}
