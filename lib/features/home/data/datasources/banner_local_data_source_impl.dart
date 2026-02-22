import '../../domain/entities/banner_promo.dart';
import 'banner_local_data_source.dart';

class BannerLocalDataSourceImpl implements BannerLocalDataSource {
  /// Banners com texto do tema (placehold.co). Verde do app.
  @override
  List<BannerPromo> getBanners() => [
        const BannerPromo(
          id: '1',
          title: 'Ofertas da Semana',
          imageUrl:
              'https://placehold.co/800x400/2E7D32/ffffff?text=Ofertas+da+Semana',
          subtitle: 'Até 50% off em diversos produtos',
        ),
        const BannerPromo(
          id: '2',
          title: 'Frescos e Naturais',
          imageUrl:
              'https://placehold.co/800x400/1B5E20/ffffff?text=Frescos+e+Naturais',
          subtitle: 'Frutas e verduras com entrega rápida',
        ),
        const BannerPromo(
          id: '3',
          title: 'My Supermarket',
          imageUrl:
              'https://placehold.co/800x400/2E7D32/ffffff?text=My+Supermarket',
          subtitle: 'Sua compra com praticidade',
        ),
      ];
}
