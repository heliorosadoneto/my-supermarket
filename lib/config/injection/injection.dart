import 'package:app_supermercado/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:app_supermercado/features/auth/data/datasources/auth_local_data_source_impl.dart';
import 'package:app_supermercado/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:app_supermercado/features/auth/domain/repositories/auth_repository.dart';
import 'package:app_supermercado/features/auth/domain/usecases/get_current_user.dart';
import 'package:app_supermercado/features/auth/domain/usecases/login_with_google.dart';
import 'package:app_supermercado/features/auth/domain/usecases/logout.dart';
import 'package:app_supermercado/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:app_supermercado/features/cart/data/datasources/cart_local_data_source.dart';
import 'package:app_supermercado/features/cart/data/datasources/cart_local_data_source_impl.dart';
import 'package:app_supermercado/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:app_supermercado/features/cart/domain/repositories/cart_repository.dart';
import 'package:app_supermercado/features/cart/domain/usecases/add_to_cart.dart';
import 'package:app_supermercado/features/cart/domain/usecases/get_cart.dart';
import 'package:app_supermercado/features/cart/domain/usecases/update_cart_quantity.dart';
import 'package:app_supermercado/features/cart/domain/usecases/watch_cart.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:app_supermercado/features/checkout/data/datasources/checkout_local_data_source.dart';
import 'package:app_supermercado/features/checkout/data/datasources/checkout_local_data_source_impl.dart';
import 'package:app_supermercado/features/checkout/data/repositories/checkout_repository_impl.dart';
import 'package:app_supermercado/features/checkout/domain/repositories/checkout_repository.dart';
import 'package:app_supermercado/features/checkout/domain/usecases/get_delivery_options.dart';
import 'package:app_supermercado/features/checkout/domain/usecases/get_payment_methods.dart';
import 'package:app_supermercado/features/checkout/domain/usecases/set_address.dart';
import 'package:app_supermercado/features/checkout/domain/usecases/set_delivery_option.dart';
import 'package:app_supermercado/features/checkout/domain/usecases/set_delivery_time.dart';
import 'package:app_supermercado/features/checkout/domain/usecases/set_payment_method.dart';
import 'package:app_supermercado/features/checkout/presentation/bloc/checkout_cubit.dart';
import 'package:app_supermercado/features/home/data/datasources/banner_local_data_source.dart';
import 'package:app_supermercado/features/home/data/datasources/banner_local_data_source_impl.dart';
import 'package:app_supermercado/features/home/data/repositories/banner_repository_impl.dart';
import 'package:app_supermercado/features/home/domain/repositories/banner_repository.dart';
import 'package:app_supermercado/features/home/domain/usecases/get_banners.dart';
import 'package:app_supermercado/features/home/presentation/bloc/home_cubit.dart';
import 'package:app_supermercado/features/products/data/datasources/product_local_data_source.dart';
import 'package:app_supermercado/features/products/data/datasources/product_local_data_source_impl.dart';
import 'package:app_supermercado/features/products/data/repositories/product_repository_impl.dart';
import 'package:app_supermercado/features/products/domain/repositories/product_repository.dart';
import 'package:app_supermercado/features/products/domain/usecases/get_promo_products.dart';
import 'package:app_supermercado/features/products/domain/usecases/get_products.dart';
import 'package:app_supermercado/features/products/domain/usecases/search_products.dart';
import 'package:app_supermercado/features/products/presentation/bloc/products_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  _registerCore();
  _registerHome();
  _registerProducts();
  _registerCart();
  _registerAuth();
  _registerCheckout();
}

void _registerCore() {}

void _registerHome() {
  sl.registerLazySingleton<BannerLocalDataSource>(
    BannerLocalDataSourceImpl.new,
  );
  sl.registerLazySingleton<BannerRepository>(
    () => BannerRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<GetBannersUseCase>(() => GetBannersUseCase(sl()));
  sl.registerLazySingleton<GetPromoProductsUseCase>(
      () => GetPromoProductsUseCase(sl()));
  sl.registerFactory<HomeCubit>(() => HomeCubit(sl(), sl()));
}

void _registerProducts() {
  sl.registerLazySingleton<ProductLocalDataSource>(
    ProductLocalDataSourceImpl.new,
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<GetProductsUseCase>(() => GetProductsUseCase(sl()));
  sl.registerLazySingleton<SearchProductsUseCase>(
      () => SearchProductsUseCase(sl()));
  sl.registerFactory<ProductsCubit>(() => ProductsCubit(sl(), sl()));
}

void _registerCart() {
  sl.registerLazySingleton<CartLocalDataSource>(
    CartLocalDataSourceImpl.new,
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<GetCartUseCase>(() => GetCartUseCase(sl()));
  sl.registerLazySingleton<AddToCartUseCase>(() => AddToCartUseCase(sl()));
  sl.registerLazySingleton<UpdateCartQuantityUseCase>(
      () => UpdateCartQuantityUseCase(sl()));
  sl.registerLazySingleton<WatchCartUseCase>(() => WatchCartUseCase(sl()));
  sl.registerLazySingleton<CartCubit>(
      () => CartCubit(sl(), sl(), sl(), sl()));
}

void _registerAuth() {
  sl.registerLazySingleton<AuthLocalDataSource>(
    AuthLocalDataSourceImpl.new,
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<LoginWithGoogleUseCase>(
      () => LoginWithGoogleUseCase(sl()));
  sl.registerLazySingleton<GetCurrentUserUseCase>(
      () => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(sl()));
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl(), sl(), sl()));
}

void _registerCheckout() {
  sl.registerLazySingleton<CheckoutLocalDataSource>(
    CheckoutLocalDataSourceImpl.new,
  );
  sl.registerLazySingleton<CheckoutRepository>(
    () => CheckoutRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<GetDeliveryOptionsUseCase>(
      () => GetDeliveryOptionsUseCase(sl()));
  sl.registerLazySingleton<GetPaymentMethodsUseCase>(
      () => GetPaymentMethodsUseCase(sl()));
  sl.registerLazySingleton<SetDeliveryOptionUseCase>(
      () => SetDeliveryOptionUseCase(sl()));
  sl.registerLazySingleton<SetAddressUseCase>(
      () => SetAddressUseCase(sl()));
  sl.registerLazySingleton<SetDeliveryTimeUseCase>(
      () => SetDeliveryTimeUseCase(sl()));
  sl.registerLazySingleton<SetPaymentMethodUseCase>(
      () => SetPaymentMethodUseCase(sl()));
  sl.registerFactory<CheckoutCubit>(
    () => CheckoutCubit(sl(), sl(), sl(), sl(), sl(), sl()),
  );
}
