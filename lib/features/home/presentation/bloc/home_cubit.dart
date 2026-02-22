import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_banners.dart';
import '../../../products/domain/usecases/get_promo_products.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getBanners, this._getPromoProducts) : super(const HomeInitial());

  final GetBannersUseCase _getBanners;
  final GetPromoProductsUseCase _getPromoProducts;

  Future<void> loadBanners() async {
    emit(const HomeLoading());
    final bannersResult = await _getBanners();
    final promoResult = await _getPromoProducts();
    bannersResult.fold(
      (f) => emit(HomeError(f.message ?? 'Erro ao carregar')),
      (banners) {
        promoResult.fold(
          (f) => emit(HomeSuccess(banners, [])),
          (promoProducts) => emit(HomeSuccess(banners, promoProducts)),
        );
      },
    );
  }
}
