import 'package:app_supermercado/core/constants/app_sizes.dart';
import 'package:app_supermercado/core/theme/app_text_theme.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_state.dart';
import 'package:app_supermercado/features/products/domain/entities/product.dart';
import 'package:app_supermercado/features/products/presentation/widgets/product_detail_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListItem extends StatelessWidget {
  const ProductListItem({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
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
        return Card(
          child: InkWell(
            onTap: () => showProductDetailSheet(context, product),
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingXs),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                    child: SizedBox(
                      height: 82,
                      child: CachedNetworkImage(
                      imageUrl: product.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      errorWidget: (_, __, ___) =>
                          const Icon(Icons.image_not_supported),
                    ),
                  ),
                ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: 12,
                        ) ??
                        const TextStyle(fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'R\$${product.price.toStringAsFixed(2)}',
                    style: AppTextTheme.priceStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (quantity == 0)
                    SizedBox(
                      height: 28,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          context.read<CartCubit>().addToCart(product);
                        },
                        icon: const Icon(Icons.add_shopping_cart, size: 14),
                        label: const Text('Carrinho'),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                        ),
                      ),
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          icon: const Icon(Icons.remove_circle_outline,
                              size: 20),
                          onPressed: () {
                          if (quantity <= 1) {
                            context.read<CartCubit>().updateQuantity(
                                product.id, 0);
                          } else {
                            context.read<CartCubit>()
                                .updateQuantity(product.id, quantity - 1);
                          }
                        },
                        ),
                        Text('$quantity',
                            style: const TextStyle(fontSize: 13)),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          icon: const Icon(Icons.add_circle_outline, size: 20),
                          onPressed: () {
                            context.read<CartCubit>()
                                .updateQuantity(product.id, quantity + 1);
                          },
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
