import 'package:app_supermercado/config/injection/injection.dart';
import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/widgets/shimmer_loading.dart';
import 'package:app_supermercado/features/home/presentation/bloc/home_cubit.dart';
import 'package:app_supermercado/features/home/presentation/bloc/home_state.dart';
import 'package:app_supermercado/features/home/presentation/widgets/home_banner.dart';
import 'package:app_supermercado/features/home/presentation/widgets/home_promo_list.dart';
import 'package:app_supermercado/features/home/presentation/widgets/home_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeCubit>()..loadBanners(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final bannerHeight = screenHeight * 0.35;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingLg,
                    vertical: AppSizes.paddingMd,
                  ),
                  child: HomeSearchBar(),
                ),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return SizedBox(
                        height: bannerHeight,
                        child: ShimmerLoading(
                          height: bannerHeight,
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusMd),
                        ),
                      );
                    }
                    if (state is HomeError) {
                      return const SizedBox.shrink();
                    }
                    if (state is HomeSuccess) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HomeBanner(
                            banners: state.banners,
                            height: bannerHeight,
                          ),
                          const SizedBox(height: AppSizes.paddingLg),
                          HomePromoList(products: state.promoProducts),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
                const SizedBox(height: AppSizes.paddingMd),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
