import 'package:app_supermercado/config/injection/injection.dart';
import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/widgets/shimmer_loading.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_state.dart';
import 'package:app_supermercado/features/products/presentation/bloc/products_cubit.dart';
import 'package:app_supermercado/features/products/presentation/bloc/products_state.dart';
import 'package:app_supermercado/features/products/presentation/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProductsCubit>()..loadProducts(),
      child: const _ProductsView(),
    );
  }
}

class _ProductsView extends StatelessWidget {
  const _ProductsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtos'),
        actions: [
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              final count = state is CartSuccess ? state.totalItems : 0;
              return IconButton(
                icon: Badge(
                  label: Text('$count'),
                  isLabelVisible: count > 0,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                onPressed: () => context.push('/cart'),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMd),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Pesquisar produtos...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (q) => context.read<ProductsCubit>().search(q),
            ),
          ),
          Expanded(
            child: BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                if (state is ProductsLoading) {
                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingMd,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.78,
                      crossAxisSpacing: AppSizes.paddingXs,
                      mainAxisSpacing: AppSizes.paddingXs,
                    ),
                    itemCount: 6,
                    itemBuilder: (_, __) => const ShimmerLoading(
                      height: 160,
                    ),
                  );
                }
                if (state is ProductsError) {
                  return Center(child: Text(state.message));
                }
                if (state is ProductsSuccess) {
                  if (state.products.isEmpty) {
                    return const Center(
                      child: Text('Nenhum produto encontrado'),
                    );
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingMd,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.78,
                      crossAxisSpacing: AppSizes.paddingXs,
                      mainAxisSpacing: AppSizes.paddingXs,
                    ),
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      return ProductListItem(
                        product: state.products[index],
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
