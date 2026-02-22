import '../../domain/entities/banner_promo.dart';

abstract class BannerLocalDataSource {
  List<BannerPromo> getBanners();
}
