import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/theme/app_text_theme.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_state.dart';
import 'package:app_supermercado/features/products/domain/entities/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showProductDetailSheet(BuildContext context, Product product) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, scrollController) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppSizes.radiusXl),
          ),
        ),
        child: ProductDetailSheet(
          product: product,
          scrollController: scrollController,
        ),
      ),
    ),
  );
}

class ProductDetailSheet extends StatelessWidget {
  const ProductDetailSheet({
    super.key,
    required this.product,
    required this.scrollController,
  });

  final Product product;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      children: [
        Center(
          child: Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.4,
                  ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingMd),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          child: SizedBox(
            height: 220,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: product.imageUrl,
              fit: BoxFit.cover,
              placeholder: (_, __) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (_, __, ___) => const Icon(
                Icons.image_not_supported,
                size: 48,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingMd),
        Text(
          product.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          'R\$${product.price.toStringAsFixed(2)} / ${product.unit}',
          style: AppTextTheme.priceStyle.copyWith(fontSize: 20),
        ),
        if (product.description != null && product.description!.isNotEmpty) ...[
          const SizedBox(height: AppSizes.paddingMd),
          Text(
            product.description!,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
        const SizedBox(height: AppSizes.paddingLg),
        BlocBuilder<CartCubit, CartState>(
          buildWhen: (a, b) =>
              (a is CartSuccess && b is CartSuccess) &&
              (a.items.any((i) => i.product.id == product.id) ||
                  b.items.any((i) => i.product.id == product.id)),
          builder: (context, cartState) {
            final quantity = cartState is CartSuccess
                ? (cartState.items
                        .where((i) => i.product.id == product.id)
                        .map((i) => i.quantity)
                        .firstOrNull ??
                    0)
                : 0;
            if (quantity == 0) {
              return SizedBox(
                height: AppSizes.buttonMinHeight,
                child: FilledButton.icon(
                  onPressed: () {
                    context.read<CartCubit>().addToCart(product);
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Adicionar ao carrinho'),
                ),
              );
            }
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filled(
                  icon: const Icon(Icons.remove),
                  onPressed: () {
                    if (quantity <= 1) {
                      context.read<CartCubit>().updateQuantity(product.id, 0);
                    } else {
                      context
                          .read<CartCubit>()
                          .updateQuantity(product.id, quantity - 1);
                    }
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    '$quantity',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    context
                        .read<CartCubit>()
                        .updateQuantity(product.id, quantity + 1);
                  },
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
