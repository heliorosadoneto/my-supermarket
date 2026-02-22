import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/theme/app_text_theme.dart';
import 'package:app_supermercado/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:app_supermercado/features/auth/presentation/bloc/auth_state.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_state.dart';
import 'package:app_supermercado/features/cart/presentation/widgets/cart_item_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carrinho')),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartInitial || state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CartError) {
            return Center(child: Text(state.message));
          }
          if (state is CartSuccess) {
            if (state.items.isEmpty) {
              return const Center(
                child: Text('Seu carrinho está vazio'),
              );
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSizes.paddingMd),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      return CartItemTile(item: state.items[index]);
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingMd),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total',
                              style:
                                  Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              'R\$${state.totalAmount.toStringAsFixed(2)}',
                              style: AppTextTheme.priceStyle.copyWith(
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSizes.paddingMd),
                        SizedBox(
                          width: double.infinity,
                          height: AppSizes.buttonMinHeight,
                          child: FilledButton(
                            onPressed: () {
                              final authState = context.read<AuthCubit>().state;
                              if (authState is! AuthSuccess) {
                                context.push('/auth/login');
                              } else {
                                context.push('/checkout');
                              }
                            },
                            child: const Text('Finalizar compra'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
